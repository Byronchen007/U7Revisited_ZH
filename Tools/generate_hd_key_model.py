#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
程式化生成《創世紀 VII：重製版》Shape 641 中世紀鍛造立體 3D 鑰匙模型、MTL 材質與 512x512 高清金屬紋理，
並輸出多視角離線預覽圖供結構與光影檢查。
"""

import math
from pathlib import Path
from typing import List, Tuple

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

Vec3 = Tuple[float, float, float]
Vec2 = Tuple[float, float]


def v_add(a: Vec3, b: Vec3) -> Vec3:
    """向量相加。"""
    return (a[0] + b[0], a[1] + b[1], a[2] + b[2])


def v_sub(a: Vec3, b: Vec3) -> Vec3:
    """向量相減。"""
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def v_mul(a: Vec3, s: float) -> Vec3:
    """向量乘純量。"""
    return (a[0] * s, a[1] * s, a[2] * s)


def v_dot(a: Vec3, b: Vec3) -> float:
    """向量內積。"""
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def v_cross(a: Vec3, b: Vec3) -> Vec3:
    """向量外積。"""
    return (
        a[1] * b[2] - a[2] * b[1],
        a[2] * b[0] - a[0] * b[2],
        a[0] * b[1] - a[1] * b[0],
    )


def v_norm(a: Vec3) -> Vec3:
    """向量正規化，若接近零向量則回傳預設朝上法線。"""
    length = math.sqrt(a[0] * a[0] + a[1] * a[1] + a[2] * a[2])
    if length < 1e-8:
        return (0.0, 1.0, 0.0)
    return (a[0] / length, a[1] / length, a[2] / length)


def rot_z(v: Vec3, deg: float) -> Vec3:
    """將向量繞 Z 軸旋轉指定角度。"""
    rad = math.radians(deg)
    c = math.cos(rad)
    s = math.sin(rad)
    return (v[0] * c - v[1] * s, v[0] * s + v[1] * c, v[2])


def rot_x(v: Vec3, deg: float) -> Vec3:
    """將向量繞 X 軸旋轉指定角度。"""
    rad = math.radians(deg)
    c = math.cos(rad)
    s = math.sin(rad)
    return (v[0], v[1] * c - v[2] * s, v[1] * s + v[2] * c)


def rot_y(v: Vec3, deg: float) -> Vec3:
    """將向量繞 Y 軸旋轉指定角度。"""
    rad = math.radians(deg)
    c = math.cos(rad)
    s = math.sin(rad)
    return (v[0] * c + v[2] * s, v[1], -v[0] * s + v[2] * c)


class MeshBuilder:
    """累積幾何頂點、UV、平滑法線與三角面片。"""

    def __init__(self) -> None:
        self.verts: List[Vec3] = []
        self.uvs: List[Vec2] = []
        self.norms: List[Vec3] = []
        # 每個三角形以 (vi, ti, ni) 1-based 索引記錄三個頂點
        self.faces: List[Tuple[Tuple[int, int, int], Tuple[int, int, int], Tuple[int, int, int]]] = []

    def add_vtn(self, pos: Vec3, uv: Vec2, norm: Vec3) -> int:
        """新增共用同索引的頂點、UV 與法線，回傳 1-based 索引。"""
        self.verts.append(pos)
        self.uvs.append(uv)
        self.norms.append(v_norm(norm))
        return len(self.verts)

    def add_tri(self, i0: int, i1: int, i2: int) -> None:
        """新增一個三角形（三個頂點皆共用 v/vt/vn 索引），並自動確保幾何捲繞與平均頂點法線同向（CCW 朝外）。"""
        v0 = self.verts[i0 - 1]
        v1 = self.verts[i1 - 1]
        v2 = self.verts[i2 - 1]
        gn = v_cross(v_sub(v1, v0), v_sub(v2, v0))
        vn_sum = v_add(v_add(self.norms[i0 - 1], self.norms[i1 - 1]), self.norms[i2 - 1])
        if v_dot(gn, vn_sum) < 0.0:
            i1, i2 = i2, i1
        self.faces.append(((i0, i0, i0), (i1, i1, i1), (i2, i2, i2)))

    def add_quad(self, i0: int, i1: int, i2: int, i3: int) -> None:
        """新增一個四邊形並拆為兩個逆時針三角形。"""
        self.add_tri(i0, i1, i2)
        self.add_tri(i0, i2, i3)

    def add_torus_xz(
        self,
        center: Vec3,
        major_r: float,
        minor_r: float,
        major_seg: int = 32,
        minor_seg: int = 16,
        y_scale: float = 1.0,
        uv_y_range: Tuple[float, float] = (0.08, 0.42),
    ) -> None:
        """建立平躺於 XZ 平面的圓環體（Torus），可調整 Y 軸壓扁比例呈現鍛造立體厚度。"""
        grid: List[List[int]] = []
        v0, v1 = uv_y_range
        for i in range(major_seg + 1):
            u = i / major_seg
            theta = u * math.tau
            ct = math.cos(theta)
            st = math.sin(theta)
            ring: List[int] = []
            for j in range(minor_seg + 1):
                w = j / minor_seg
                phi = w * math.tau
                cp = math.cos(phi)
                sp = math.sin(phi)
                r = major_r + minor_r * cp
                px = center[0] + r * ct
                py = center[1] + minor_r * sp * y_scale
                pz = center[2] + r * st
                # 考量 y_scale 後的正確橢圓截面積法線
                nx = cp * ct
                ny = sp / max(y_scale, 1e-4)
                nz = cp * st
                uv = (0.05 + 0.90 * u, v0 + (v1 - v0) * w)
                ring.append(self.add_vtn((px, py, pz), uv, (nx, ny, nz)))
            grid.append(ring)

        for i in range(major_seg):
            for j in range(minor_seg):
                a = grid[i][j]
                b = grid[i + 1][j]
                c = grid[i + 1][j + 1]
                d = grid[i][j + 1]
                self.add_quad(a, d, c, b)

    def add_swept_tube(
        self,
        p0: Vec3,
        p1: Vec3,
        r0: float,
        r1: float,
        seg: int = 16,
        cap_start: bool = True,
        cap_end: bool = True,
        uv_y_range: Tuple[float, float] = (0.45, 0.72),
    ) -> None:
        """沿 p0 -> p1 建立平滑圓柱或圓錐管，支援兩端圓蓋封口。"""
        axis = v_sub(p1, p0)
        length = math.sqrt(v_dot(axis, axis))
        if length < 1e-6:
            return
        d_dir = v_mul(axis, 1.0 / length)
        up_ref = (0.0, 1.0, 0.0) if abs(d_dir[1]) < 0.95 else (1.0, 0.0, 0.0)
        t1 = v_norm(v_cross(up_ref, d_dir))
        t2 = v_norm(v_cross(d_dir, t1))

        dr = r0 - r1
        slope = dr / max(length, 1e-6)
        v0, v1 = uv_y_range

        ring0: List[int] = []
        ring1: List[int] = []
        for j in range(seg + 1):
            u = j / seg
            ang = u * math.tau
            ca = math.cos(ang)
            sa = math.sin(ang)
            radial = v_add(v_mul(t1, ca), v_mul(t2, sa))
            norm = v_norm(v_add(radial, v_mul(d_dir, slope)))
            ring0.append(self.add_vtn(v_add(p0, v_mul(radial, r0)), (0.05 + 0.90 * u, v0), norm))
            ring1.append(self.add_vtn(v_add(p1, v_mul(radial, r1)), (0.05 + 0.90 * u, v1), norm))

        for j in range(seg):
            self.add_quad(ring0[j], ring0[j + 1], ring1[j + 1], ring1[j])

        if cap_start and r0 > 1e-5:
            c0 = self.add_vtn(p0, (0.5, v0), v_mul(d_dir, -1.0))
            cap_ring: List[int] = []
            for j in range(seg + 1):
                u = j / seg
                ang = u * math.tau
                radial = v_add(v_mul(t1, math.cos(ang)), v_mul(t2, math.sin(ang)))
                cap_ring.append(
                    self.add_vtn(v_add(p0, v_mul(radial, r0)), (0.5 + 0.2 * math.cos(ang), v0), v_mul(d_dir, -1.0))
                )
            for j in range(seg):
                self.add_tri(c0, cap_ring[j + 1], cap_ring[j])

        if cap_end and r1 > 1e-5:
            c1 = self.add_vtn(p1, (0.5, v1), d_dir)
            cap_ring_e: List[int] = []
            for j in range(seg + 1):
                u = j / seg
                ang = u * math.tau
                radial = v_add(v_mul(t1, math.cos(ang)), v_mul(t2, math.sin(ang)))
                cap_ring_e.append(
                    self.add_vtn(v_add(p1, v_mul(radial, r1)), (0.5 + 0.2 * math.cos(ang), v1), d_dir)
                )
            for j in range(seg):
                self.add_tri(c1, cap_ring_e[j], cap_ring_e[j + 1])

    def add_lathe_x(
        self,
        profile: List[Tuple[float, float]],
        y_center: float = 0.0,
        z_center: float = 0.0,
        seg: int = 20,
        uv_y_range: Tuple[float, float] = (0.45, 0.72),
    ) -> None:
        """繞 X 軸車削成形（含平滑端點收口與圓環頸圈）。"""
        n = len(profile)
        if n < 2:
            return
        v0, v1 = uv_y_range

        # 先依切線斜率推算每個剖面點的圓弧法線
        prof_norms: List[Tuple[float, float]] = []
        for idx in range(n):
            x, r = profile[idx]
            if r < 1e-5:
                # 端點封口法線指向外端
                nx = -1.0 if idx == 0 else 1.0
                prof_norms.append((nx, 0.0))
                continue
            p_prev = profile[max(0, idx - 1)]
            p_next = profile[min(n - 1, idx + 1)]
            dx = p_next[0] - p_prev[0]
            dr = p_next[1] - p_prev[1]
            # 沿 +x 前進時，外法線正交方向為 (-dr, dx)
            ln = math.hypot(-dr, dx)
            if ln < 1e-6:
                prof_norms.append((0.0, 1.0))
            else:
                prof_norms.append((-dr / ln, dx / ln))

        rings: List[List[int]] = []
        for idx, (px, pr) in enumerate(profile):
            v_uv = v0 + (v1 - v0) * (idx / max(1, n - 1))
            pnx, pnr = prof_norms[idx]
            ring: List[int] = []
            for j in range(seg + 1):
                u = j / seg
                ang = u * math.tau
                ca = math.cos(ang)
                sa = math.sin(ang)
                pos = (px, y_center + pr * ca, z_center + pr * sa)
                nrm = (pnx, pnr * ca, pnr * sa)
                ring.append(self.add_vtn(pos, (0.05 + 0.90 * u, v_uv), nrm))
            rings.append(ring)

        for idx in range(n - 1):
            for j in range(seg):
                a = rings[idx][j]
                b = rings[idx + 1][j]
                c = rings[idx + 1][j + 1]
                d = rings[idx][j + 1]
                self.add_quad(a, b, c, d)

    def add_beveled_prism_box(
        self,
        x0: float,
        x1: float,
        y0: float,
        y1: float,
        z0: float,
        z1: float,
        bevel: float = 0.005,
        uv_y_range: Tuple[float, float] = (0.74, 0.97),
    ) -> None:
        """建立帶柔邊倒角的立體方塊（用於鑰匙齒片與幾何浮雕），每個面獨立硬法線呈現俐落斜角高光。"""
        bx0, bx1 = x0 + bevel, x1 - bevel
        by0, by1 = y0 + bevel, y1 - bevel
        bz0, bz1 = z0 + bevel, z1 - bevel
        v0, v1 = uv_y_range

        def add_face(p0: Vec3, p1: Vec3, p2: Vec3, p3: Vec3, uv_box: Tuple[float, float, float, float]) -> None:
            e1 = v_sub(p1, p0)
            e2 = v_sub(p2, p0)
            n = v_norm(v_cross(e1, e2))
            ua, ub, va, vb = uv_box
            i0 = self.add_vtn(p0, (ua, va), n)
            i1 = self.add_vtn(p1, (ub, va), n)
            i2 = self.add_vtn(p2, (ub, vb), n)
            i3 = self.add_vtn(p3, (ua, vb), n)
            self.add_quad(i0, i1, i2, i3)

        u_mid = 0.5
        uv_main = (0.08, 0.92, v0, v1)
        uv_bev = (0.12, 0.88, v0 + 0.03, v1 - 0.03)

        # 六個主表面（外推點）
        add_face((bx0, y1, bz1), (bx1, y1, bz1), (bx1, y1, bz0), (bx0, y1, bz0), uv_main)  # 上 +Y
        add_face((bx0, y0, bz0), (bx1, y0, bz0), (bx1, y0, bz1), (bx0, y0, bz1), uv_main)  # 下 -Y
        add_face((bx0, by0, z1), (bx1, by0, z1), (bx1, by1, z1), (bx0, by1, z1), uv_main)  # 前 +Z
        add_face((bx1, by0, z0), (bx0, by0, z0), (bx0, by1, z0), (bx1, by1, z0), uv_main)  # 後 -Z
        add_face((x0, by0, bz0), (x0, by0, bz1), (x0, by1, bz1), (x0, by1, bz0), uv_bev)   # 左 -X
        add_face((x1, by0, bz1), (x1, by0, bz0), (x1, by1, bz0), (x1, by1, bz1), uv_bev)   # 右 +X

        # 十二條 45 度倒角斜面
        # 上四邊
        add_face((bx0, by1, z1), (bx1, by1, z1), (bx1, y1, bz1), (bx0, y1, bz1), uv_bev)
        add_face((bx1, by1, z0), (bx0, by1, z0), (bx0, y1, bz0), (bx1, y1, bz0), uv_bev)
        add_face((x0, by1, bz0), (x0, by1, bz1), (bx0, y1, bz1), (bx0, y1, bz0), uv_bev)
        add_face((x1, by1, bz1), (x1, by1, bz0), (bx1, y1, bz0), (bx1, y1, bz1), uv_bev)
        # 下四邊
        add_face((bx1, by0, z1), (bx0, by0, z1), (bx0, y0, bz1), (bx1, y0, bz1), uv_bev)
        add_face((bx0, by0, z0), (bx1, by0, z0), (bx1, y0, bz0), (bx0, y0, bz0), uv_bev)
        add_face((x0, by0, bz1), (x0, by0, bz0), (bx0, y0, bz0), (bx0, y0, bz1), uv_bev)
        add_face((x1, by0, bz0), (x1, by0, bz1), (bx1, y0, bz1), (bx1, y0, bz0), uv_bev)
        # 四條垂直角柱倒角
        add_face((x0, by0, bz1), (bx0, by0, z1), (bx0, by1, z1), (x0, by1, bz1), uv_bev)
        add_face((bx1, by0, z1), (x1, by0, bz1), (x1, by1, bz1), (bx1, by1, z1), uv_bev)
        add_face((x1, by0, bz0), (bx1, by0, z0), (bx1, by1, z0), (x1, by1, bz0), uv_bev)
        add_face((bx0, by0, z0), (x0, by0, bz0), (x0, by1, bz0), (bx0, by1, z0), uv_bev)

        # 八個三角角隅倒角
        add_face((x0, by1, bz1), (bx0, by1, z1), (bx0, y1, bz1), (x0, by1, bz1), (u_mid, u_mid, v0, v0))
        add_face((bx1, by1, z1), (x1, by1, bz1), (bx1, y1, bz1), (bx1, by1, z1), (u_mid, u_mid, v0, v0))
        add_face((x1, by1, bz0), (bx1, by1, z0), (bx1, y1, bz0), (x1, by1, bz0), (u_mid, u_mid, v0, v0))
        add_face((bx0, by1, z0), (x0, by1, bz0), (bx0, y1, bz0), (bx0, by1, z0), (u_mid, u_mid, v0, v0))

        add_face((bx0, by0, z1), (x0, by0, bz1), (bx0, y0, bz1), (bx0, by0, z1), (u_mid, u_mid, v0, v0))
        add_face((x1, by0, bz1), (bx1, by0, z1), (bx1, y0, bz1), (x1, by0, bz1), (u_mid, u_mid, v0, v0))
        add_face((bx1, by0, z0), (x1, by0, bz0), (bx1, y0, bz0), (bx1, by0, z0), (u_mid, u_mid, v0, v0))
        add_face((x0, by0, bz0), (bx0, by0, z0), (bx0, y0, bz0), (x0, by0, bz0), (u_mid, u_mid, v0, v0))

    def transform_and_ground(self, tilt_deg: float = -10.0, min_y_target: float = 0.005) -> None:
        """將整體模型繞 Z 軸微仰後，置中 XZ 並將最低點對齊至 min_y_target 避免 Z-fighting。"""
        # 修正上面角隅倒角因四邊形重複頂點產生退化三角形，先跳過退化面
        clean_faces = []
        for f in self.faces:
            a, b, c = f[0][0], f[1][0], f[2][0]
            if a != b and b != c and a != c:
                clean_faces.append(f)
        self.faces = clean_faces

        new_verts = [rot_z(v, tilt_deg) for v in self.verts]
        new_norms = [v_norm(rot_z(n, tilt_deg)) for n in self.norms]

        xs = [v[0] for v in new_verts]
        ys = [v[1] for v in new_verts]
        zs = [v[2] for v in new_verts]

        cx = 0.5 * (min(xs) + max(xs))
        cz = 0.5 * (min(zs) + max(zs))
        dy = min_y_target - min(ys)

        self.verts = [(v[0] - cx, v[1] + dy, v[2] - cz) for v in new_verts]
        self.norms = new_norms


def build_key_geometry() -> MeshBuilder:
    """組裝經典中世紀華麗鍛造 3D 鑰匙幾何體。"""
    mb = MeshBuilder()

    # 1. 華麗外環鑰匙柄（Bow）與內圈細裝飾邊環
    bow_center = (-0.21, 0.0, 0.0)
    mb.add_torus_xz(bow_center, major_r=0.125, minor_r=0.027, major_seg=36, minor_seg=18, y_scale=1.15, uv_y_range=(0.06, 0.40))
    mb.add_torus_xz(bow_center, major_r=0.088, minor_r=0.011, major_seg=32, minor_seg=12, y_scale=1.05, uv_y_range=(0.06, 0.40))

    # 2. 鑰匙柄內部三葉／十字鏤空支架與中央菱形寶石凸台（保留鏤空感與華麗細節）
    spoke_r = 0.012
    mb.add_swept_tube((-0.315, 0.0, 0.0), (-0.105, 0.0, 0.0), spoke_r, spoke_r, seg=12, uv_y_range=(0.44, 0.70))
    mb.add_swept_tube((-0.21, 0.0, -0.105), (-0.21, 0.0, 0.105), spoke_r, spoke_r, seg=12, uv_y_range=(0.44, 0.70))
    # 對角短飾肋
    d_off = 0.072
    mb.add_swept_tube((-0.21 - d_off, 0.0, -d_off), (-0.21 + d_off, 0.0, d_off), 0.0085, 0.0085, seg=10, uv_y_range=(0.44, 0.70))
    mb.add_swept_tube((-0.21 - d_off, 0.0, d_off), (-0.21 + d_off, 0.0, -d_off), 0.0085, 0.0085, seg=10, uv_y_range=(0.44, 0.70))
    # 中央立體浮雕圓鈕
    mb.add_lathe_x(
        [
            (-0.248, 0.000),
            (-0.244, 0.020),
            (-0.228, 0.036),
            (-0.210, 0.042),
            (-0.192, 0.036),
            (-0.176, 0.020),
            (-0.172, 0.000),
        ],
        seg=18,
        uv_y_range=(0.06, 0.40),
    )

    # 3. 柄尾端小飾冠與雙道車削頸環 + 鑰匙桿 + 圓頭尖端（一體車削連續曲線）
    # 尾端裝飾冠 (-0.375 -> -0.325)
    mb.add_lathe_x(
        [
            (-0.376, 0.000),
            (-0.371, 0.016),
            (-0.358, 0.025),
            (-0.344, 0.018),
            (-0.330, 0.024),
            (-0.315, 0.000),
        ],
        seg=16,
        uv_y_range=(0.44, 0.70),
    )

    # 主頸環、鑰匙長桿與圓柱尖端 (-0.110 -> +0.365)
    shaft_profile = [
        (-0.110, 0.000),
        (-0.104, 0.030),
        (-0.090, 0.044),  # 大頸環 1
        (-0.078, 0.044),
        (-0.070, 0.029),
        (-0.060, 0.038),  # 小頸環 2
        (-0.050, 0.038),
        (-0.042, 0.024),  # 桿身段
        (0.095, 0.023),
        (0.103, 0.030),   # 齒片前小環節
        (0.113, 0.030),
        (0.120, 0.023),
        (0.320, 0.021),
        (0.330, 0.028),   # 末端裝飾凸環
        (0.342, 0.027),
        (0.355, 0.018),
        (0.364, 0.008),
        (0.368, 0.000),
    ]
    mb.add_lathe_x(shaft_profile, seg=20, uv_y_range=(0.44, 0.70))

    # 4. 精雕雙齒槽立體鑰匙齒片（Bit & Wards，朝 +Z 方向伸出，含倒角斜邊）
    # 齒橋底座（連接桿身與齒片）
    mb.add_beveled_prism_box(0.145, 0.305, -0.016, 0.016, 0.010, 0.062, bevel=0.0045, uv_y_range=(0.74, 0.96))
    # 後段短齒
    mb.add_beveled_prism_box(0.150, 0.195, -0.015, 0.015, 0.052, 0.112, bevel=0.004, uv_y_range=(0.74, 0.96))
    # 中間細小護齒突刺
    mb.add_beveled_prism_box(0.208, 0.236, -0.012, 0.012, 0.052, 0.088, bevel=0.0035, uv_y_range=(0.74, 0.96))
    # 前端長主齒 + 橫向T字鎖鉤（經典中世紀開門齒形）
    mb.add_beveled_prism_box(0.248, 0.300, -0.015, 0.015, 0.052, 0.132, bevel=0.004, uv_y_range=(0.74, 0.96))
    mb.add_beveled_prism_box(0.228, 0.308, -0.016, 0.016, 0.114, 0.142, bevel=0.004, uv_y_range=(0.74, 0.96))

    # 微仰 -10 度讓柄端稍微離地受光，最低點對齊 y=0.005 防 Z-fighting
    mb.transform_and_ground(tilt_deg=-10.0, min_y_target=0.005)
    return mb


def generate_hd_metal_texture(out_png: Path, size: int = 512) -> None:
    """
    生成 512x512 無黑邊鍛造亮金屬紋理。
    保持低飽和度（sat < 0.08）與高明度（195~248），使 realisticModel.fs 自動套用強金屬高光與 Fresnel 邊緣光，
    並完美承接 C++ 傳入的 32 種原版色調（金/銀/銅/藍/紅/綠/紫/鐵）。
    """
    rng = np.random.default_rng(20261213)
    y_idx, x_idx = np.mgrid[0:size, 0:size].astype(np.float32)
    u = x_idx / size
    v = y_idx / size

    # 基底為溫潤中性的亮鍛金屬灰白（222~236）
    base = np.full((size, size), 226.0, dtype=np.float32)

    # 橫向拉絲刷紋（多頻諧波 + 微雜訊沿 X 拉長）
    brushed = rng.normal(0.0, 5.5, (size, size // 8)).astype(np.float32)
    brushed_img = Image.fromarray(np.clip(brushed + 128.0, 0, 255).astype(np.uint8), mode="L")
    brushed_img = brushed_img.resize((size, size), Image.Resampling.BICUBIC)
    brushed_arr = np.asarray(brushed_img, dtype=np.float32) - 128.0
    base += brushed_arr * 0.55

    # 多尺度手工錘打起伏（微粗糙鍛造感）
    hammer = np.zeros((size, size), dtype=np.float32)
    for grid_n, amp in [(16, 7.5), (32, 5.0), (64, 3.0)]:
        patch = rng.normal(0.0, 1.0, (grid_n, grid_n)).astype(np.float32)
        p_img = Image.fromarray(np.clip(patch * 40.0 + 128.0, 0, 255).astype(np.uint8), mode="L")
        p_img = p_img.resize((size, size), Image.Resampling.BICUBIC)
        hammer += (np.asarray(p_img, dtype=np.float32) - 128.0) / 40.0 * amp
    base += hammer

    # 依 UV 區塊分帶加入柔和轉折陰影與高光帶（0.06~0.40 環柄、0.44~0.70 桿頸、0.74~0.96 齒片）
    band_mod = np.zeros_like(base)
    # 環柄斜向拋光反射帶
    band_mod += np.sin((u * 2.0 + v * 3.0) * math.tau) * 5.0
    # 頸環與齒根柔和環境遮蔽（不產生黑線，僅加深至 186 左右增加立體對比）
    ao_collar = np.exp(-((v - 0.44) / 0.018) ** 2) * 26.0
    ao_groove = np.exp(-((v - 0.74) / 0.015) ** 2) * 24.0
    # 齒片邊緣微磨亮高光
    edge_shine = np.where((v > 0.74) & (v < 0.96), np.sin((v - 0.74) / 0.22 * math.pi) * 10.0, 0.0)
    lum = np.clip(base + band_mod + edge_shine - ao_collar - ao_groove, 178.0, 248.0)

    # 保持極低飽和度的金屬微暖銀白（R/G/B 幾乎一致，sat ~ 0.03）
    r = np.clip(lum * 1.015, 0, 255).astype(np.uint8)
    g = np.clip(lum * 1.005, 0, 255).astype(np.uint8)
    b = np.clip(lum * 0.985, 0, 255).astype(np.uint8)
    a = np.full((size, size), 255, dtype=np.uint8)

    rgba = np.stack([r, g, b, a], axis=-1)
    out_img = Image.fromarray(rgba, mode="RGBA")
    out_img = out_img.filter(ImageFilter.SMOOTH_MORE)
    out_img.save(out_png)


def write_obj_and_mtl(mb: MeshBuilder, obj_path: Path, mtl_path: Path, tex_rel: str) -> None:
    """輸出 OBJ 與 MTL 檔案（供 Raylib 與 OpenGL 載入）。"""
    mtl_name = "key_forged_metal"
    mtl_lines = [
        "# 程式化生成鍛造立體 3D 鑰匙材質",
        f"newmtl {mtl_name}",
        "Ka 1.000 1.000 1.000",
        "Kd 1.000 1.000 1.000",
        "Ks 0.650 0.650 0.650",
        "Ns 64.000",
        "d 1.0",
        f"map_Kd {tex_rel}",
        "",
    ]
    mtl_path.write_text("\n".join(mtl_lines), encoding="utf-8")

    lines = [
        "# 程式化生成《創世紀 VII：重製版》Shape 641 立體 3D 鑰匙模型",
        f"mtllib {mtl_path.name}",
        "o gold_key_0641",
        f"usemtl {mtl_name}",
    ]
    for vx, vy, vz in mb.verts:
        lines.append(f"v {vx:.6f} {vy:.6f} {vz:.6f}")
    for u, v in mb.uvs:
        lines.append(f"vt {u:.6f} {1.0 - v:.6f}")
    for nx, ny, nz in mb.norms:
        lines.append(f"vn {nx:.6f} {ny:.6f} {nz:.6f}")
    for (v0, t0, n0), (v1, t1, n1), (v2, t2, n2) in mb.faces:
        lines.append(f"f {v0}/{t0}/{n0} {v1}/{t1}/{n1} {v2}/{t2}/{n2}")
    lines.append("")
    obj_path.write_text("\n".join(lines), encoding="utf-8")


def render_preview(mb: MeshBuilder, tex_path: Path, preview_path: Path) -> None:
    """以純軟體深度緩衝渲染多視角與多種金屬色調的離線預覽圖，方便人工目視檢驗幾何與法線。"""
    tex_arr = np.asarray(Image.open(tex_path).convert("RGB"), dtype=np.float32) / 255.0
    th, tw, _ = tex_arr.shape

    verts = np.array(mb.verts, dtype=np.float32)
    norms = np.array(mb.norms, dtype=np.float32)
    uvs = np.array(mb.uvs, dtype=np.float32)
    tris_idx = np.array([[f[0][0] - 1, f[1][0] - 1, f[2][0] - 1] for f in mb.faces], dtype=np.int32)

    panels = [
        ("金鑰匙 (等角視角 / Frame 0)", (45.0, -35.0), (1.00, 0.85, 0.36)),
        ("亮銀鑰匙 (俯斜特寫 / Frame 1)", (25.0, -52.0), (0.89, 0.91, 0.95)),
        ("藍鋼鑰匙 (側仰立體感 / Frame 4)", (15.0, -18.0), (0.42, 0.66, 1.00)),
        ("翡翠綠鑰匙 (背面齒雕 / Frame 6)", (-135.0, -35.0), (0.42, 0.93, 0.52)),
    ]

    pw, ph = 420, 320
    canvas = Image.new("RGB", (pw * 2, ph * 2), (34, 30, 26))
    draw = ImageDraw.Draw(canvas)

    sun = np.array([0.58, 0.72, 0.38], dtype=np.float32)
    sun /= np.linalg.norm(sun)

    for idx, (label, (yaw_d, pitch_d), tint) in enumerate(panels):
        # 旋轉所有頂點至攝影機空間
        cy, sy = math.cos(math.radians(yaw_d)), math.sin(math.radians(yaw_d))
        cp, sp = math.cos(math.radians(pitch_d)), math.sin(math.radians(pitch_d))

        # 繞 Y 再繞 X
        vx = verts[:, 0] * cy + verts[:, 2] * sy
        vz0 = -verts[:, 0] * sy + verts[:, 2] * cy
        vy = verts[:, 1] * cp - vz0 * sp
        vz = verts[:, 1] * sp + vz0 * cp

        nx = norms[:, 0] * cy + norms[:, 2] * sy
        nz0 = -norms[:, 0] * sy + norms[:, 2] * cy
        ny = norms[:, 1] * cp - nz0 * sp
        nz = norms[:, 1] * sp + nz0 * cp
        n_view = np.stack([nx, ny, nz], axis=-1)

        # 簡單正交投影至面板
        scale = 420.0
        sx = vx * scale + pw * 0.5
        sy_px = -vy * scale + ph * 0.52

        img_buf = np.full((ph, pw, 3), np.array([42, 36, 30], dtype=np.float32) / 255.0, dtype=np.float32)
        z_buf = np.full((ph, pw), -1e9, dtype=np.float32)

        # 依深度由後往前疊加光柵化（軟體預覽快速路徑）
        tri_z = (vz[tris_idx[:, 0]] + vz[tris_idx[:, 1]] + vz[tris_idx[:, 2]]) / 3.0
        order = np.argsort(tri_z)

        tint_arr = np.array(tint, dtype=np.float32)
        view_dir = np.array([0.0, 0.0, 1.0], dtype=np.float32)
        # 轉動太陽光到相同攝影機視角做預覽打光
        lsx = sun[0] * cy + sun[2] * sy
        lsz0 = -sun[0] * sy + sun[2] * cy
        lsy = sun[1] * cp - lsz0 * sp
        lsz = sun[1] * sp + lsz0 * cp
        l_view = np.array([lsx, lsy, lsz], dtype=np.float32)
        l_view /= np.linalg.norm(l_view)
        half_v = l_view + view_dir
        half_v /= np.linalg.norm(half_v)

        for ti in order:
            i0, i1, i2 = tris_idx[ti]
            # 背面剔除（視空間 +Z 朝向鏡頭）
            ax, ay = sx[i1] - sx[i0], sy_px[i1] - sy_px[i0]
            bx, by = sx[i2] - sx[i0], sy_px[i2] - sy_px[i0]
            if ax * by - ay * bx >= 0:
                continue

            min_x = max(0, int(math.floor(min(sx[i0], sx[i1], sx[i2]))))
            max_x = min(pw - 1, int(math.ceil(max(sx[i0], sx[i1], sx[i2]))))
            min_y = max(0, int(math.floor(min(sy_px[i0], sy_px[i1], sy_px[i2]))))
            max_y = min(ph - 1, int(math.ceil(max(sy_px[i0], sy_px[i1], sy_px[i2]))))
            if min_x > max_x or min_y > max_y:
                continue

            area = (sx[i1] - sx[i0]) * (sy_px[i2] - sy_px[i0]) - (sy_px[i1] - sy_px[i0]) * (sx[i2] - sx[i0])
            if abs(area) < 1e-6:
                continue

            gx, gy = np.meshgrid(np.arange(min_x, max_x + 1), np.arange(min_y, max_y + 1))
            w0 = ((sx[i1] - gx) * (sy_px[i2] - gy) - (sy_px[i1] - gy) * (sx[i2] - gx)) / area
            w1 = ((sx[i2] - gx) * (sy_px[i0] - gy) - (sy_px[i2] - gy) * (sx[i0] - gx)) / area
            w2 = 1.0 - w0 - w1
            inside = (w0 >= 0.0) & (w1 >= 0.0) & (w2 >= 0.0)
            if not np.any(inside):
                continue

            pz = w0 * vz[i0] + w1 * vz[i1] + w2 * vz[i2]
            sub_z = z_buf[min_y : max_y + 1, min_x : max_x + 1]
            mask = inside & (pz > sub_z)
            if not np.any(mask):
                continue

            sub_z[mask] = pz[mask]
            pn = (
                w0[..., None] * n_view[i0]
                + w1[..., None] * n_view[i1]
                + w2[..., None] * n_view[i2]
            )
            pn_len = np.linalg.norm(pn, axis=-1, keepdims=True)
            pn = pn / np.maximum(pn_len, 1e-6)

            pu = np.clip((w0 * uvs[i0, 0] + w1 * uvs[i1, 0] + w2 * uvs[i2, 0]) * (tw - 1), 0, tw - 1).astype(np.int32)
            pv = np.clip((w0 * uvs[i0, 1] + w1 * uvs[i1, 1] + w2 * uvs[i2, 1]) * (th - 1), 0, th - 1).astype(np.int32)
            tex_c = tex_arr[pv, pu]

            ndotl = np.clip(np.sum(pn * l_view, axis=-1) * 0.5 + 0.5, 0.0, 1.0)
            spec = np.power(np.clip(np.sum(pn * half_v, axis=-1), 0.0, 1.0), 48.0) * 0.48
            rim = np.power(1.0 - np.clip(pn[..., 2], 0.0, 1.0), 3.0) * 0.14
            lit = tex_c * tint_arr * (0.42 + 0.72 * ndotl[..., None]) + spec[..., None] + rim[..., None] * tint_arr

            sub_img = img_buf[min_y : max_y + 1, min_x : max_x + 1]
            sub_img[mask] = np.clip(lit[mask], 0.0, 1.0)

        panel_img = Image.fromarray((img_buf * 255.0).astype(np.uint8), mode="RGB")
        px_off = (idx % 2) * pw
        py_off = (idx // 2) * ph
        canvas.paste(panel_img, (px_off, py_off))
        draw.text((px_off + 12, py_off + 10), label, fill=(240, 224, 170))

    canvas.save(preview_path)


def main() -> None:
    repo = Path(r"d:\github_games\U7Revisited")
    models_dir = repo / "Redist" / "Models" / "3dmodels"
    obj_path = models_dir / "gold_key_0641.obj"
    mtl_path = models_dir / "gold_key_0641.mtl"
    png_path = models_dir / "gold_key_0641.png"

    scratch_dir = Path(
        r"C:\Users\byron\.gemini\antigravity\brain\238469c4-4dc8-46a1-9b31-0f81ba8c5cab\scratch"
    )
    scratch_dir.mkdir(parents=True, exist_ok=True)
    preview_path = scratch_dir / "hd_key_preview.png"

    mb = build_key_geometry()
    generate_hd_metal_texture(png_path, size=512)
    write_obj_and_mtl(mb, obj_path, mtl_path, "Models/3dmodels/gold_key_0641.png")

    # 自我校驗無 NaN 與法線長度正常
    xs = [v[0] for v in mb.verts]
    ys = [v[1] for v in mb.verts]
    zs = [v[2] for v in mb.verts]
    for v in mb.verts:
        assert all(math.isfinite(c) for c in v)
    for n in mb.norms:
        ln = math.sqrt(v_dot(n, n))
        assert 0.99 <= ln <= 1.01, f"法線未正規化: {ln}"

    cw_inverted = 0
    for f in mb.faces:
        v0 = mb.verts[f[0][0] - 1]
        v1 = mb.verts[f[1][0] - 1]
        v2 = mb.verts[f[2][0] - 1]
        gn = v_cross(v_sub(v1, v0), v_sub(v2, v0))
        vn_sum = v_add(v_add(mb.norms[f[0][2] - 1], mb.norms[f[1][2] - 1]), mb.norms[f[2][2] - 1])
        if v_dot(gn, vn_sum) < 0.0:
            cw_inverted += 1
    assert cw_inverted == 0, f"偵測到反轉捲繞面片: {cw_inverted}"
    print(f"捲繞方向檢查通過: CCW={len(mb.faces)}, CW(inverted)={cw_inverted}")

    print(f"已生成 3D 鑰匙模型: {obj_path}")
    print(f"  頂點數: {len(mb.verts)}, 法線數: {len(mb.norms)}, 三角面數: {len(mb.faces)}")
    print(f"  X: [{min(xs):.4f}, {max(xs):.4f}] span={max(xs) - min(xs):.4f}")
    print(f"  Y: [{min(ys):.4f}, {max(ys):.4f}] span={max(ys) - min(ys):.4f}")
    print(f"  Z: [{min(zs):.4f}, {max(zs):.4f}] span={max(zs) - min(zs):.4f}")
    print(f"已生成高清貼圖: {png_path} ({png_path.stat().st_size} bytes)")

    render_preview(mb, png_path, preview_path)
    print(f"已輸出多視角離線預覽圖: {preview_path}")


if __name__ == "__main__":
    main()
