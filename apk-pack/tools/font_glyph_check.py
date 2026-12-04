# -*- coding: utf-8 -*-
"""最小字体覆盖检查器（不依赖 fontTools）：读 cmap format 4/12，判断字符是否有字形。

用法: python font_glyph_check.py "䴙䴘" font1.ttf font2.ttf ...
"""
import io
import os
import struct
import sys


def read_tables(data):
    if data[:4] == b"ttcf":
        offset = struct.unpack(">I", data[12:16])[0]
    else:
        offset = 0
    num = struct.unpack(">H", data[offset + 4:offset + 6])[0]
    tables = {}
    for i in range(num):
        p = offset + 12 + i * 16
        tag = data[p:p + 4].decode("latin-1")
        off, length = struct.unpack(">II", data[p + 8:p + 16])
        tables[tag] = (off, length)
    return tables


def parse_cmap(data, tables):
    if "cmap" not in tables:
        return set()
    base = tables["cmap"][0]
    n = struct.unpack(">H", data[base + 2:base + 4])[0]
    cps = set()
    for i in range(n):
        p = base + 4 + i * 8
        pid, eid, off = struct.unpack(">HHI", data[p:p + 8])
        sub = base + off
        fmt = struct.unpack(">H", data[sub:sub + 2])[0]
        if fmt == 4:
            segx2 = struct.unpack(">H", data[sub + 6:sub + 8])[0]
            seg = segx2 // 2
            ends = struct.unpack(">%dH" % seg, data[sub + 14:sub + 14 + segx2])
            starts_p = sub + 16 + segx2
            starts = struct.unpack(">%dH" % seg, data[starts_p:starts_p + segx2])
            deltas = struct.unpack(">%dh" % seg, data[starts_p + segx2:starts_p + 2 * segx2])
            ranges_p = starts_p + 2 * segx2
            ranges = struct.unpack(">%dH" % seg, data[ranges_p:ranges_p + segx2])
            for k in range(seg):
                s, e, d, r = starts[k], ends[k], deltas[k], ranges[k]
                for c in range(s, min(e, 0xFFFF) + 1):
                    if c == 0xFFFF:
                        continue
                    if r == 0:
                        g = (c + d) & 0xFFFF
                    else:
                        gp = ranges_p + 2 * k + r + 2 * (c - s)
                        g = struct.unpack(">H", data[gp:gp + 2])[0]
                        if g:
                            g = (g + d) & 0xFFFF
                    if g:
                        cps.add(c)
        elif fmt == 12:
            ngroup = struct.unpack(">I", data[sub + 12:sub + 16])[0]
            for k in range(ngroup):
                gp = sub + 16 + k * 12
                sc, ec, sg = struct.unpack(">III", data[gp:gp + 12])
                for c in range(sc, ec + 1):
                    cps.add(c)
    return cps


def check(font_path, text):
    data = io.open(font_path, "rb").read()
    tables = read_tables(data)
    cps = parse_cmap(data, tables)
    missing = [ch for ch in text if ord(ch) not in cps]
    return missing, len(cps)


if __name__ == "__main__":
    text = sys.argv[1]
    fonts = sys.argv[2:]
    for f in fonts:
        try:
            missing, total = check(f, text)
            flag = "OK" if not missing else "缺 " + " ".join("U+%04X" % ord(c) for c in missing)
            print("%-46s 码位数=%-6d %s" % (os.path.basename(f), total, flag))
        except Exception as e:
            print("%-46s 解析失败: %s" % (os.path.basename(f), e))
