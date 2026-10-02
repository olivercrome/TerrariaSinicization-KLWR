#!/usr/bin/env python3
import os
import sys
import shutil
from datetime import datetime

# ==========================================
#              【默认参数（可被交互覆盖）】
# ==========================================
DEFAULT_CHAR_LIMIT_BIAOZHUN = 21000     # 发布版：全量（完整 CJK 基本区 ≈20992 + 字库/符号/原版字形）
DEFAULT_CHAR_LIMIT_ZITITIHUAN = 24000   # 自用版：全量 + 扩展
BASE_CHARSET = "7000汉字 符号 英文字符集.txt"
# 额外字库（全量并入；两份都读，缺哪个都行）
EXTRA_CHARSETS = [
    "7000汉字 符号 英文字符集.txt",     # ≈ 一级+二级（6990 汉字）
    "14000字字库【lzup收集】.txt",      # 扩充（12836 汉字 + 扩展A）
]
TARGET_DIR = "./"
CHARS_SOURCE_BIAOZHUN = "chars_for_bmfc_biaozhun.txt"
CHARS_SOURCE_ZITITIHUAN = "chars_for_bmfc_zititihuan.txt"

# ---- siyong（私用）组：汉字来源改为 14000 字字库，不再顺次补 CJK ----
SIYONG_CHARSET = "14000字字库【lzup收集】.txt"
CHARS_SOURCE_SIYONG = "chars_for_bmfc_siyong.txt"

# 两个分组各自的 .bmfc 文件
BMFC_FILES_BIAOZHUN = [
    "Death_Text_biaozhun.bmfc",
    "Mouse_Text_biaozhun.bmfc"
]
BMFC_FILES_ZITITIHUAN = [
    "Death_Text_zititihuan.bmfc",
    "Mouse_Text_zititihuan.bmfc"
]
# siyong 的 bmfc；不存在时从同名 zititihuan 版本复制（保证上半部分参数一致）
BMFC_FILES_SIYONG = [
    "Death_Text_siyong.bmfc",
    "Mouse_Text_siyong.bmfc"
]
SIYONG_TEMPLATE = {
    "Death_Text_siyong.bmfc": "Death_Text_zititihuan.bmfc",
    "Mouse_Text_siyong.bmfc": "Mouse_Text_zititihuan.bmfc",
}
# ==========================================

# 自动符号范围（同之前，无变化）
symbol_ranges = [
    (0x0020, 0x002F),    # 空格 ! " # $ % & ' ( ) * + , - . /
    (0x0030, 0x0039),    # 0-9
    (0x003A, 0x0040),    # : ; < = > ? @
    (0x0041, 0x005A),    # A-Z
    (0x005B, 0x0060),    # [ \ ] ^ _ `
    (0x0061, 0x007A),    # a-z
    (0x007B, 0x007E),    # { | } ~
    (0x00A1, 0x00BF),    # 拉丁扩展符号
    (0x00D7, 0x00D7),    # ×
    (0x00F7, 0x00F7),    # ÷
    (0x002B, 0x002B),    # +
    (0x002D, 0x002D),    # -
    (0x003C, 0x003E),    # < = >
    (0x00B1, 0x00B3),    # ± ² ³
    (0x00B9, 0x00B9),    # ¹
    (0x00BC, 0x00BE),    # ¼ ½ ¾
    (0x0391, 0x03A9),    # 希腊大写
    (0x03B1, 0x03C9),    # 希腊小写
    (0x0410, 0x044F),    # 俄文大小写
    (0x2010, 0x2027),    # 通用标点（安全子集：破折号/引号/省略号/项目符号等）
    (0x2030, 0x205E),    # 通用标点（安全子集：千分号/角分秒/单双角括号等）
    # ⚠️ 切勿再写 (0x2000, 0x206F) 整段！其中：
    #    U+200B–U+200F 零宽空格/连接符/方向标记、U+2028–U+202E 行分隔与双向控制、
    #    U+2060–U+206F 不可见运算符 —— 游戏读到这些控制字符会【黑屏】。
    (0x2190, 0x21FF),    # 箭头
    (0x2202, 0x2202),    # ∂
    (0x2207, 0x2207),    # ∇
    (0x221A, 0x221A),    # √
    (0x221E, 0x221E),    # ∞
    (0x2229, 0x2229),    # ∩
    (0x2248, 0x2248),    # ≈
    (0x2260, 0x2260),    # ≠
    (0x2264, 0x2265),    # ≤ ≥
    (0x3000, 0x303F),    # 中文标点
    (0x3041, 0x3096),    # 平假名
    (0x3099, 0x309E),
    (0x30A1, 0x30FA),    # 片假名
    (0x30FC, 0x30FE),
    (0xFF01, 0xFF0F),    # 全角标点
    (0xFF1A, 0xFF20),
    (0xFF3B, 0xFF40),
    (0xFF5B, 0xFF5E),
    (0xFFE0, 0xFFE5),
]

def is_safe_cp(cp):
    """判断码位是否能被游戏/字体二进制安全处理（不能 → 一律剔除，否则可能黑屏）。"""
    if cp < 0x20 or (0x7F <= cp <= 0x9F):
        return False                      # 控制字符（含换行、C1 控制）
    if 0x2000 <= cp <= 0x200F:
        return False                      # 各类空格 + 零宽空格/连接符/方向标记
    if 0x2028 <= cp <= 0x202F:
        return False                      # 行/段分隔符 + 双向控制 + 窄不换行空格
    if 0x205F <= cp <= 0x206F:
        return False                      # 中数学空格 + 不可见运算符/格式字符
    if cp == 0xFEFF:
        return False                      # BOM / 零宽不换行空格
    if 0xD800 <= cp <= 0xDFFF:
        return False                      # 代理区
    if 0xFDD0 <= cp <= 0xFDEF or (cp & 0xFFFE) == 0xFFFE:
        return False                      # 非字符
    if cp > 0xFFFF:
        return False                      # 非 BMP：字体字形 id 是 ushort，会被截断
    return True


def filter_charset(chars):
    """剔除危险码位。"""
    return {c for c in chars if is_safe_cp(ord(c))}


def load_xna_font_ids(path):
    """从 XNA 字体二进制里读出全部字形 id。

    格式：byte 页数 | int32 字形数 | 字形×47B（id 在记录 +32 处、uint16）| int32 lineHeight | ...
    """
    try:
        with open(path, 'rb') as f:
            data = f.read()
        if len(data) < 5:
            return []
        count = int.from_bytes(data[1:5], 'little')
        ids = []
        for i in range(count):
            off = 5 + i * 47
            if off + 47 > len(data):
                break
            ids.append(int.from_bytes(data[off + 32:off + 34], 'little'))
        return ids
    except Exception as e:
        print(f"   ⚠️  读取原版字体 {path} 失败：{e}")
        return []


def merge_original_font_ids(charset):
    """把原版字体的全部字形 id 并入字符集。

    目的：原版字体覆盖了拉丁-1/拉丁扩展等大量字符（欧洲语言），
    而"汉字字库 + 符号范围表"不含这些 → 会缺字。并入后保证"原版有的字我们一定有"。
    """
    added = 0
    for fi in ("FontInfo/Death_Text.txt", "FontInfo/Mouse_Text.txt"):
        if not os.path.exists(fi):
            continue
        for cid in load_xna_font_ids(fi):
            if 0 < cid <= 0xFFFF and chr(cid) not in charset:
                charset.add(chr(cid))
                added += 1
    if added:
        print(f"   ➕ 并入原版字体的字形 id：新增 {added} 个（补齐拉丁-1/扩展等，避免缺字）")
    return charset


def load_base_charset():
    """读取基础字库文件（全量并入 EXTRA_CHARSETS 里能读到的每一份）"""
    chars = set()
    for name in EXTRA_CHARSETS:
        if not os.path.exists(name):
            print(f"⚠️  未找到 {name}，跳过")
            continue
        with open(name, 'r', encoding='utf-8') as f:
            text = f.read()
        n0 = len(chars)
        for ch in text:
            if ch not in ('\n', '\r', ' ', '\t'):
                chars.add(ch)
        print(f"✅ 加载字库 {name}：+{len(chars) - n0} 个字符（累计 {len(chars)}）")
    return chars

def calculate_min_limit():
    """计算最小字符数：自动符号 + 基础字库"""
    charset = set()
    for start, end in symbol_ranges:
        for cp in range(start, end+1):
            charset.add(chr(cp))
    base = load_base_charset()
    charset.update(base)
    return len(filter_charset(charset))

def generate_charset_and_config(char_limit, output_file):
    """根据指定的上限生成字表和 BMFont 配置"""
    charset = set()

    # 1. 加入所有自动符号
    for start, end in symbol_ranges:
        for cp in range(start, end+1):
            charset.add(chr(cp))

    # 2. 加入基础字库
    base = load_base_charset()
    charset.update(base)

    # 3. 从 CJK 基本区补汉字
    CJK_START = 0x4E00
    cp = CJK_START
    while len(charset) < char_limit and cp <= 0x9FFF:
        ch = chr(cp)
        if ch not in charset:
            charset.add(ch)
        cp += 1

    # 3.5 并入原版字体的全部字形 id（保证不缺"原版有的字"，如拉丁-1/拉丁扩展、符号）
    charset = merge_original_font_ids(charset)

    # 4. 安全过滤：剔除控制字符/零宽/双向控制/非 BMP 等危险码位（否则游戏可能黑屏）
    before = len(charset)
    charset = filter_charset(charset)
    removed = before - len(charset)
    if removed:
        print(f"   🛡️  已剔除 {removed} 个危险码位（控制/零宽/双向控制/非 BMP 等）")

    total = len(charset)
    print(f"   ✅ 最终字库：{total} 个字符（上限 {char_limit}）")

    # 4. 写入 full_charset.txt（这里覆盖写，但两组用的是同一份，后生成的会覆盖前一个，实际影响不大）
    sorted_chars = sorted(charset, key=lambda c: ord(c))
    with open("full_charset.txt", 'w', encoding='utf-8') as f:
        for ch in sorted_chars:
            f.write(ch + '\n')

    # 5. 生成 chars= 配置
    codes = [ord(c) for c in sorted_chars]
    ranges = []
    start = end = codes[0]
    for c in codes[1:]:
        if c == end + 1:
            end = c
        else:
            ranges.append(str(start) if start == end else f"{start}-{end}")
            start = end = c
    ranges.append(str(start) if start == end else f"{start}-{end}")

    chunks = [ranges[i:i+50] for i in range(0, len(ranges), 50)]
    chars_lines = "\n".join(["chars=" + ",".join(chunk) for chunk in chunks])

    with open(output_file, 'w', encoding='utf-8') as out:
        out.write(chars_lines + '\n')

    return total

def load_siyong_charset():
    """读取 siyong 专用的 14000 字字库（每行一个字符）"""
    charset = set()
    if os.path.exists(SIYONG_CHARSET):
        with open(SIYONG_CHARSET, 'r', encoding='utf-8') as f:
            for line in f:
                line = line.strip()
                if line and not line.startswith('#'):
                    charset.update(line)
        print(f"✅ 加载 siyong 字库：{len(charset)} 个字符")
    else:
        print(f"⚠️  未找到 {SIYONG_CHARSET}，siyong 将仅用符号+基础字库。")
    return charset

def generate_siyong_charset(output_file):
    """siyong：符号 + 基础字库 + 14000 字字库（不做 CJK 顺次补足）

    与 biaozhun/zititihuan 的区别仅在汉字来源：不再从 0x4E00 顺次补到上限，
    而是采用精挑的 14000 字字库。不写 full_charset.txt，避免影响原逻辑产物。
    """
    charset = set()

    # 1. 自动符号
    for start, end in symbol_ranges:
        for cp in range(start, end+1):
            charset.add(chr(cp))

    # 2. 基础字库
    charset.update(load_base_charset())

    # 3. 14000 字字库
    charset.update(load_siyong_charset())

    total = len(charset)
    print(f"   ✅ 最终字库：{total} 个字符（基础 + 14000 字库）")

    # 4. 生成 chars= 配置（不覆盖 full_charset.txt）
    sorted_chars = sorted(charset, key=lambda c: ord(c))
    codes = [ord(c) for c in sorted_chars]
    ranges = []
    start = end = codes[0]
    for c in codes[1:]:
        if c == end + 1:
            end = c
        else:
            ranges.append(str(start) if start == end else f"{start}-{end}")
            start = end = c
    ranges.append(str(start) if start == end else f"{start}-{end}")

    chunks = [ranges[i:i+50] for i in range(0, len(ranges), 50)]
    chars_lines = "\n".join(["chars=" + ",".join(chunk) for chunk in chunks])

    with open(output_file, 'w', encoding='utf-8') as out:
        out.write(chars_lines + '\n')

    return total

def ensure_siyong_bmfc():
    """siyong 的 bmfc 不存在时，从对应 zititihuan 版本复制（只复制，不生成 chars）"""
    for dst, src in SIYONG_TEMPLATE.items():
        if not os.path.exists(dst):
            if os.path.exists(src):
                shutil.copy2(src, dst)
                print(f"   📄 新建 {dst}（复制自 {src}）")
            else:
                print(f"   ⚠️  模板 {src} 不存在，无法创建 {dst}")

def backup_and_update_bmfc(chars_source, bmfc_files, label):
    """根据 chars 源文件更新指定的 bmfc 文件列表"""
    if not os.path.exists(chars_source):
        print(f"❌ 未找到 {chars_source}，跳过 {label} 更新。")
        return 0, 0

    with open(chars_source, 'r', encoding='utf-8') as f:
        chars_content = f.read()

    success = 0
    fail = 0
    reports = []

    for filename in bmfc_files:
        filepath = os.path.join(TARGET_DIR, filename)
        if not os.path.exists(filepath):
            reports.append(f"   ⚠️  {filename}：文件不存在，跳过")
            fail += 1
            continue

        try:
            bak_path = filepath + ".bak"
            shutil.copy2(filepath, bak_path)

            with open(filepath, 'r', encoding='utf-8') as f:
                lines = f.readlines()
            new_lines = [line for line in lines if not line.startswith("chars=")]
            if new_lines and not new_lines[-1].endswith('\n'):
                new_lines[-1] += '\n'
            new_lines.append(chars_content)

            with open(filepath, 'w', encoding='utf-8') as f:
                f.writelines(new_lines)

            reports.append(f"   ✅ {filename}：修改成功（备份 {filename}.bak）")
            success += 1
        except Exception as e:
            reports.append(f"   ❌ {filename}：修改失败 - {e}")
            fail += 1

    now = datetime.now()
    print(f"\n{'='*55}")
    print(f"  BMFC 批量更新报告 [{label}]")
    print(f"  日期：{now.strftime('%Y-%m-%d')}  时间：{now.strftime('%H:%M:%S')}")
    print(f"  成功：{success}  失败：{fail}")
    print(f"{'='*55}")
    for r in reports:
        print(r)

    return success, fail

if __name__ == "__main__":
    # 1. 计算下限
    print("正在计算最小字符数...")
    min_limit = calculate_min_limit()
    print(f"📏 自动计算的下限（符号+基础字库）: {min_limit}")
    print(f"📏 biaozhun 默认上限: {DEFAULT_CHAR_LIMIT_BIAOZHUN}")
    print(f"📏 zititihuan 默认上限: {DEFAULT_CHAR_LIMIT_ZITITIHUAN}\n")

    # 2. 交互询问 biaozhun
    user_input = input(f"请输入 biaozhun 字数上限（≥{min_limit}），直接回车使用默认 {DEFAULT_CHAR_LIMIT_BIAOZHUN}，输入其他内容则退出: ").strip()
    if user_input == "":
        char_limit_biaozhun = DEFAULT_CHAR_LIMIT_BIAOZHUN
        print(f"✅ biaozhun 使用默认上限: {char_limit_biaozhun}")
    else:
        try:
            char_limit_biaozhun = int(user_input)
        except ValueError:
            print(f"❌ 输入无效，必须是数字。流程终止。")
            sys.exit(1)
        if char_limit_biaozhun < min_limit:
            print(f"❌ 输入值 {char_limit_biaozhun} 小于下限 {min_limit}，无法生成。流程终止。")
            sys.exit(1)
        else:
            print(f"✅ biaozhun 使用自定上限: {char_limit_biaozhun}")

    # 3. 交互询问 zititihuan
    user_input = input(f"请输入 zititihuan 字数上限（≥{min_limit}），直接回车使用默认 {DEFAULT_CHAR_LIMIT_ZITITIHUAN}，输入其他内容则退出: ").strip()
    if user_input == "":
        char_limit_zititihuan = DEFAULT_CHAR_LIMIT_ZITITIHUAN
        print(f"✅ zititihuan 使用默认上限: {char_limit_zititihuan}")
    else:
        try:
            char_limit_zititihuan = int(user_input)
        except ValueError:
            print(f"❌ 输入无效，必须是数字。流程终止。")
            sys.exit(1)
        if char_limit_zititihuan < min_limit:
            print(f"❌ 输入值 {char_limit_zititihuan} 小于下限 {min_limit}，无法生成。流程终止。")
            sys.exit(1)
        else:
            print(f"✅ zititihuan 使用自定上限: {char_limit_zititihuan}")

    # 4. 生成 biaozhun 字表并更新
    print(f"\n▶ [biaozhun] 开始生成字表，上限 {char_limit_biaozhun} ...")
    generate_charset_and_config(char_limit_biaozhun, CHARS_SOURCE_BIAOZHUN)
    backup_and_update_bmfc(CHARS_SOURCE_BIAOZHUN, BMFC_FILES_BIAOZHUN, "biaozhun")

    # 5. 生成 zititihuan 字表并更新
    print(f"\n▶ [zititihuan] 开始生成字表，上限 {char_limit_zititihuan} ...")
    generate_charset_and_config(char_limit_zititihuan, CHARS_SOURCE_ZITITIHUAN)
    backup_and_update_bmfc(CHARS_SOURCE_ZITITIHUAN, BMFC_FILES_ZITITIHUAN, "zititihuan")

    # 6. siyong：bmfc 不存在则从 zititihuan 复制，然后用 14000 字库生成 chars
    print(f"\n▶ [siyong] 准备 bmfc ...")
    ensure_siyong_bmfc()
    print(f"\n▶ [siyong] 开始生成字表（{SIYONG_CHARSET}）...")
    generate_siyong_charset(CHARS_SOURCE_SIYONG)
    backup_and_update_bmfc(CHARS_SOURCE_SIYONG, BMFC_FILES_SIYONG, "siyong")