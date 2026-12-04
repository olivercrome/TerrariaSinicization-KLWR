# -*- coding: utf-8 -*-
"""剥离临时标记（【鞭】/【钩】）。打包前必须跑一次；有残留会报错。

用法：python strip_marker.py [--check]
  --check  只检查不修改，发现残留返回非 0
"""
import io, os, sys

L = r"D:\GitHub\TerrariaSinicization-KLWR\Localization"
MARKS = ("【鞭】", "【钩】")
CHECK = "--check" in sys.argv

total = 0
for f in sorted(os.listdir(L)):
    if not f.endswith(".json"):
        continue
    p = os.path.join(L, f)
    raw = io.open(p, encoding="utf-8").read()
    n = sum(raw.count(m) for m in MARKS)
    if n == 0:
        continue
    total += n
    if CHECK:
        print("残留 %-16s %d 处" % (f, n))
    else:
        for m in MARKS:
            raw = raw.replace(m, "")
        io.open(p, "w", encoding="utf-8", newline="").write(raw)
        print("已剥离 %-16s %d 处" % (f, n))

print(("检查完成：残留合计 %d 处" if CHECK else "剥离完成：处理 %d 处") % total)
if CHECK and total:
    sys.exit(1)
