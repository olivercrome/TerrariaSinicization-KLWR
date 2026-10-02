# -*- coding: utf-8 -*-
"""
build_official_locale.py
========================
生成 "Localization/官方汉化/"，即【手机版官方中文 + 官方 Terraria Wiki 语言包修正】。

作用
----
UnpackTerrariaTextAsset 的 -localize / -build 会用本目录（Localization/官方汉化/）下的
11 个 {Category}.json 整体覆盖游戏里的【西班牙语】资源（es-ES / es），
从而把「官方汉化」作为一种可切换语言提供给玩家，与「悠然汉化」形成对照。

数据来源
--------
底料： output/original-zh-Hans/zh-Hans*.json      （共 11 个文件）
       由 `-extractzh` 从原版 data.unity3d 抽出，是手机版自带官方中文的完整内容。
       ⚠ 它**不是** key 全集：官方中文偶尔漏译条目（如 ItemTooltip.OldStyleParkourBook），
         这些 key 在中文底料里根本不存在。

基准： output/original-en-US/en-US*.json          （共 11 个文件）
       同样由 `-extractzh` 抽出（第三个参数传 en-US），是游戏英文资源的原始内容。
       它是**权威 key 全集**：游戏按 key 查表，en-US 有 = 手机版确实会读这个 key。
       所以「该不该落地」一律以 en-US 为准，而不是以官方中文底料为准。

叠加： 官方 Terraria Wiki 简体中文语言包（PC 创意工坊「语言包」）
       https://terraria.wiki.gg/zh/wiki/语言包
       解压 .zip 后取 Content/Localization/zh-Hans-wiki.json

       ⚠ 它是【增量修正包】：只含被 wiki 编辑改动过的 55 个 category / 977 条，
         不是完整语言文件。必须在完整底料上叠加后才可用于手机版。

转换规则
--------
  * 逐文件处理 Base / Game / Items / NPCs / Town / Projectiles / Legacy / Mobile
    / PS4 / Switch / XBO（手机版把 275 个 category 拆在这 11 个资源里）。
  * 落地判定完全以 **en-US 基准** 为准：
      - 该文件的 en-US 里没有这个 category  -> 跳过（本文件本来就不放这个分类）
      - 该文件的 en-US 里没有这个 key       -> 跳过（手机版确实不读此 key）
      - en-US 有该 key：
          * 中文底料已有 -> 用 wiki 译文覆盖（值相同则不动）
          * 中文底料没有 -> **新增该 key**（补上官方漏译，值取 wiki 译文）
          * 中文底料没有、wiki 也没译 -> **兜底照抄**：从同名的自制汉化
            Localization/{Cat}.json 里照抄该 key 的译文。
            典型例子：Mobile / DiscordPresence.*（手机版专属 key，PC 版 wiki 语言包不含）。
            若自制汉化也没有该 key，本次不写入，游戏会回落显示英文原文。
  * 「新增 / 兜底」只发生在「en-US 有 + 成品缺该 key」同时成立时，
    绝不会把手机版不存在的 key 塞进语言包。
  * 同一 category 可能同时出现在多个文件里（如 UI 在 Base 与 Mobile），
    每个文件独立按自己的 en-US key 集合判定，互不干扰。
  * 输出为规范 JSON（4 空格缩进、UTF-8 无 BOM、无尾随逗号）。
    游戏侧用 Newtonsoft 解析，格式无关；规范化只为便于 review 与 git diff。
  * 幂等：脚本可重复运行，结果字节级一致。

用法
----
  python build_official_locale.py --wiki "<解压目录>/Content/Localization/zh-Hans-wiki.json"

  可选参数：
    --base   中文底料目录（默认 <repo>/output/original-zh-Hans）
    --en     en-US 基准目录（默认 <repo>/output/original-en-US，key 存在性的权威来源）
    --out    输出目录（默认脚本所在目录，即 Localization/官方汉化）
    --loc    自制汉化目录（默认 <repo>/Localization）：既用于打印 category 归属，
             也作为「兜底照抄」的译文来源（见上文转换规则）
"""
import argparse
import collections
import glob
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))          # .../Localization/官方汉化 -> repo 根


def strip_trailing_commas(s):
    """游戏原始 JSON 用 Newtonsoft 解析，允许 ']' / '}' 前的尾随逗号；
    严格 JSON 解析器不接受，这里在「字符串感知」的前提下把尾随逗号删掉。"""
    out = []
    in_str = False
    esc = False
    i = 0
    n = len(s)
    while i < n:
        c = s[i]
        if in_str:
            out.append(c)
            if esc:
                esc = False
            elif c == '\\':
                esc = True
            elif c == '"':
                in_str = False
            i += 1
        else:
            if c == '"':
                in_str = True
                out.append(c)
                i += 1
            elif c == ',':
                j = i + 1
                while j < n and s[j] in ' \t\r\n':
                    j += 1
                if j < n and s[j] in ']}':
                    i += 1                      # 丢弃尾随逗号
                else:
                    out.append(c)
                    i += 1
            else:
                out.append(c)
                i += 1
    return ''.join(out)


def load(p):
    with open(p, encoding='utf-8') as f:
        raw = f.read()
    if raw and raw[0] == '\ufeff':
        raw = raw[1:]
    return json.loads(strip_trailing_commas(raw))


def dump(p, d):
    with open(p, 'w', encoding='utf-8', newline='\n') as f:
        json.dump(d, f, ensure_ascii=False, indent=4)
        f.write('\n')


def index_lang_dir(d, prefix):
    """把 <prefix>*.json 映射成 {'Base.json': path, 'Game.json': path, ...}

    抽出来的文件形如 en-US.json / en-US.Game.json，而 Localization 侧统一叫
    Base.json / Game.json（见 UnpackBundle.MatchLocalizationFile 的约定）。
    """
    files = {}
    for f in sorted(glob.glob(os.path.join(d, prefix + '*.json'))):
        n = os.path.basename(f)
        if n == prefix + '.json':
            files['Base.json'] = f
        elif n.startswith(prefix + '.'):
            files[n[len(prefix) + 1:]] = f
    return files


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--wiki', required=True, help='zh-Hans-wiki.json 路径')
    ap.add_argument('--base', default=os.path.join(REPO, 'output', 'original-zh-Hans'),
                    help='中文底料目录')
    ap.add_argument('--en', default=os.path.join(REPO, 'output', 'original-en-US'),
                    help='en-US 基准目录（key 存在性的权威来源）')
    ap.add_argument('--out', default=HERE)
    ap.add_argument('--loc', default=os.path.join(REPO, 'Localization'))
    args = ap.parse_args()

    wiki = load(args.wiki)
    print('wiki pack : %d categories, %d entries'
          % (len(wiki), sum(len(v) for v in wiki.values() if isinstance(v, dict))))
    print('base dir  : %s' % args.base)
    print('en   dir  : %s' % args.en)
    print('out dir   : %s' % args.out)

    # category 在自制汉化里的归属（只用于报告）
    cat2files = collections.defaultdict(list)
    for f in sorted(glob.glob(os.path.join(args.loc, '*.json'))):
        n = os.path.splitext(os.path.basename(f))[0]
        for cat in load(f).keys():
            cat2files[cat].append(n)

    base_files = index_lang_dir(args.base, 'zh-Hans')
    en_files = index_lang_dir(args.en, 'en-US')

    if not base_files:
        print('!! 底料目录里没有 zh-Hans*.json，请先跑 -extractzh 生成', file=sys.stderr)
        return 1
    if not en_files:
        print('!! 基准目录里没有 en-US*.json，请先跑：\n'
              '     -extractzh <原版data.unity3d> "%s" en-US' % args.en, file=sys.stderr)
        return 1
    missing_en = sorted(set(base_files) - set(en_files))
    if missing_en:
        print('!! en-US 基准缺少这些文件: %s' % ', '.join(missing_en), file=sys.stderr)
        return 1
    print('base files: %s' % ', '.join(sorted(base_files)))
    print('en   files: %s' % ', '.join(sorted(en_files)))
    print()

    os.makedirs(args.out, exist_ok=True)

    total_over = 0        # 覆盖：底料有 -> 改成 wiki 译文
    total_add = 0         # 新增：en-US 有但中文底料漏译 -> 用 wiki 译文补上
    total_fill = 0        # 兜底：wiki 也没译 -> 从自制汉化（悠然汉化）照抄
    total_same = 0        # 已一致，无需改动
    skipped = []          # en-US 也没有 -> 手机版确实不读此 key
    added = []
    filled = []
    per_cat = collections.Counter()

    for tgt, src in sorted(base_files.items()):
        d = load(src)
        en = load(en_files[tgt])
        n_over = n_add = n_fill = n_same = 0

        for cat, w in wiki.items():
            if not isinstance(w, dict):
                continue
            en_cat = en.get(cat)
            if not isinstance(en_cat, dict):
                continue                      # 本文件不放这个 category，正常跳过
            val = d.get(cat)
            if not isinstance(val, dict):
                val = {}
                d[cat] = val                  # 底料整分类缺失时补建
            for k, wv in w.items():
                if k not in en_cat:
                    skipped.append('%s / %s / %s' % (tgt, cat, k))
                    continue
                if k in val:
                    if val[k] != wv:
                        val[k] = wv
                        n_over += 1
                        per_cat[cat] += 1
                    else:
                        n_same += 1
                else:
                    val[k] = wv               # 官方中文漏译 -> 用 wiki 译文补上
                    n_add += 1
                    per_cat[cat] += 1
                    added.append('%s / %s / %s' % (tgt, cat, k))

        # ---- 兜底层：en-US 有、官方中文漏译、wiki 恰好也没译 -> 从自制汉化照抄 ----
        # 典型例子：Mobile / DiscordPresence.*（手机版专属 key，PC 版 wiki 语言包不含）。
        # 这里不补的话，游戏按 key 查表失败会回落显示英文原文（或 key 字面量）。
        # 只补「en-US 有 + 成品没有 + 悠然汉化有」三者同时成立的 key，不会引入多余条目。
        youp = os.path.join(args.loc, tgt)
        if os.path.exists(youp):
            you = load(youp)
            for cat, en_cat in en.items():
                if not isinstance(en_cat, dict):
                    continue
                you_cat = you.get(cat)
                if not isinstance(you_cat, dict):
                    continue
                hits = [k for k in en_cat if k in you_cat]
                if not hits:
                    continue
                # category 可能整分类都不在官方中文底料里（如 DiscordPresence），
                # 此时必须补建，否则官方中文漏译的这些 key 永远无法落地。
                val = d.get(cat)
                if not isinstance(val, dict):
                    val = {}
                    d[cat] = val
                for k in hits:
                    if k not in val:
                        val[k] = you_cat[k]
                        n_fill += 1
                        filled.append('%s / %s / %s' % (tgt, cat, k))

        dump(os.path.join(args.out, tgt), d)
        print('  %-16s -> 覆盖 %4d   新增 %2d   兜底 %2d   已一致 %4d'
              % (tgt, n_over, n_add, n_fill, n_same))
        total_over += n_over
        total_add += n_add
        total_fill += n_fill
        total_same += n_same

    print()
    print('TOTAL 覆盖 (底料有, 换成 wiki 译文) : %d' % total_over)
    print('TOTAL 新增 (底料漏译, 用 wiki 补上) : %d' % total_add)
    for s in added:
        print('    + %s' % s)
    print('TOTAL 兜底 (wiki 未译, 照抄自制汉化): %d' % total_fill)
    for s in filled:
        print('    * %s' % s)
    print('TOTAL 已一致(无需改动)              : %d' % total_same)
    print('TOTAL 跳过 (en-US 也没有此 key)     : %d' % len(skipped))
    if skipped:
        for s in skipped[:30]:
            print('    - %s' % s)
        if len(skipped) > 30:
            print('    ... 共 %d 条' % len(skipped))
    print()
    print('== applied per category (top 25) ==')
    for cat, n in per_cat.most_common(25):
        print('  %-38s %4d   (自制汉化归属: %s)'
              % (cat, n, ','.join(cat2files.get(cat, ['?']))))
    print()
    print('完成。输出目录：%s' % args.out)
    return 0


if __name__ == '__main__':
    sys.exit(main())
