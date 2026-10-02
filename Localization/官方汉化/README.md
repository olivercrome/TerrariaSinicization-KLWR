# Localization/官方汉化/

「**官方汉化**」语言槽的数据层：把**手机版官方中文 (zh-Hans)** 与 **官方 Terraria Wiki 语言包修正**
合成一份完整语言包，构建时整体覆盖游戏里的**西班牙语 (es / es-ES)** 资源，
让玩家能在游戏内语言菜单里把「官方汉化」当独立语言切换，与「悠然汉化」对照。

## 目录内容

| 文件 | 说明 |
| --- | --- |
| `Base.json` ~ `XBO.json` | 11 个资源文件，对应包内 `es-ES` / `es-ES.*` 语言资源 |
| `build_official_locale.py` | 生成脚本（幂等，可反复重跑） |

## 重新生成

```bash
python build_official_locale.py --wiki "<wiki语言包解压目录>/Content/Localization/zh-Hans-wiki.json"
```

前置条件（两者都由 `-extractzh` 从**未修改的原版** data.unity3d 抽出）：

- `output/original-zh-Hans/` —— 中文**底料**（跑 `Build-Local.ps1` 会自动生成）
- `output/original-en-US/` —— **en-US key 存在性基准**（`Build-Local.ps1` 已顺带生成；
  手动生成：`-extractzh <原版data.unity3d> ./output/original-en-US en-US`）

## 三条关键规则（务必了解）

1. **只有 en-US 里真实存在的 key 才会落地。**
   游戏按 key 查表，en-US 有 = 手机版真会读它。之所以不能拿中文底料当判据：
   **官方中文会漏译**——例如 `ItemTooltip.OldStyleParkourBook` 在 zh-Hans 里根本不存在，
   但 en-US 有、游戏内实际也在用。这类条目本脚本会用 **wiki 译文补进去**。
2. **逐文件各自判定。**
   同一 category 可能分散在不同文件／不同端（`BuffDescription` 在 PC 版属 `Items.json`、
   手机版属 `Game.json`；`UI` 同时存在于 `Base.json` 与 `Mobile.json`），
   脚本对每个文件按**它自己的** en-US key 集合判定，各自落地、互不干扰——既不漏也不串。
   同理，同名但属不同 category 的 key（`ItemName.OldStyleParkourBook` 与
   `ItemTooltip.OldStyleParkourBook`）按 `(category, key)` 分别匹配，绝不会互相覆盖。
3. **官方中文漏译 + wiki 也没译 → 照抄「悠然汉化」。**
   有些 key 只存在于手机版（PC 版 wiki 语言包不含），例如 `Mobile / DiscordPresence.*`
   这类 Discord 状态文本。它们会从同名的 `Localization/{Cat}.json`（悠然汉化）照抄译文，
   保证 en-US 里的 key 在 es-ES 槽**全部落地**、不回落显示英文原文。
   照抄有严格前提：**en-US 有该 key + 成品没有 + 悠然汉化有** 三者同时成立，
   所以绝不会引入多余条目；category 整体缺失时会补建。

## 生成结果统计（本次快照）

| 项 | 数量 | 说明 |
| --- | --- | --- |
| 覆盖 | 976 | 底料已有，换成 wiki 译文 |
| **新增** | **1** | 官方中文漏译、wiki 有译文 → `Items.json / ItemTooltip / OldStyleParkourBook` |
| **兜底** | **10** | 官方中文漏译、wiki 也没译 → 照抄「悠然汉化」同名 key：`Mobile.json / DiscordPresence.*` 6 条 + `Mobile.json / Mobile.TouchTemplate{Xenopunk,Roboarms,Nescre,Angryhippo}` 4 条（后 4 条是社区作者昵称，悠然汉化亦保留原名） |
| 跳过 | 75 | en-US 里也没有 → 手机版确实不读（均为 `BuffDescription` 在 `Items.json` 侧的条目，其内容实际已在 `Game.json` 落地） |

更详细的来源、转换规则与参数说明见 `build_official_locale.py` 顶部文档注释。
