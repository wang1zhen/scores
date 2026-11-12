# Scores

乐谱源文件、弦乐改编工作稿与构建工具。

| 目录 | 内容 |
| --- | --- |
| [`originals/`](originals/) | 原谱存档：PDF、MuseScore、Sibelius、MusicXML 等；已收录 Galamian 三种乐器的原谱 |
| [`galamian-scales-book/`](galamian-scales-book/) | Galamian 音阶练习书，已完成前言及三种乐器的三个八度音阶章节 |
| [`haruhikage/`](haruhikage/) | Haruhikage 弦乐四重奏工作稿与 MuseScore ↔ AI 编辑流程 |
| `scripts/`、`tests/` | 转换、构建与校验工具及测试 |

所有构建产物、临时文件和缓存均放在仓库内的 `build/` 目录，不写入 `/tmp`。

## 环境与检查

- Python 3.11+、uv、LilyPond（含 `musicxml2ly`、`lilypond-book`）。
- 整书构建另需 LuaLaTeX、latexmk 和 ElegantBook 所需的 TeX 包。
- 两个项目均以 LilyPond 2.24.4 为兼容基线。
  Python 依赖由 `uv.lock` 固定，构建时记录工具版本到 `tools.json`。

```sh
make doctor      # 查看核心工具版本
make check       # 往返转换测试与 108 条音阶检查
```

自动检查不替代 PDF 排版、原曲和声、试听及弦乐可演奏性的人工审阅。

项目级技能 `lilypond-workbench` 通过 `.opencode/skills/` 中的软链接加载，
需在本仓库旁保留 `../lilypond-workbench/`。用于辅助检查，不替代 Haruhikage 的往返流程。

## Galamian 音阶练习书

使用 LilyPond、LuaLaTeX 和 ElegantBook 排版，面向小提琴、中提琴和大提琴。
目前完成前言及各乐器第三章，其余章节为占位。

```sh
make book
make snippet SOURCE=galamian-scales-book/ly/01-violin/03-three-octave-scales/004-g-major-scale.ly
make chapter SOURCE=galamian-scales-book/lytex/01-violin/03-three-octave-scales.lytex
```

整书输出：`galamian-scales-book/build/book/galamian-scales.pdf`。
推送到 `main` 后，CI 构建并更新 `continuous` 预发布中的 `Galamian-Scales.pdf`。

音阶草稿生成、排版结构等详见 [Galamian README](galamian-scales-book/README.md)。

## Haruhikage 弦乐四重奏

全曲 139 小节。小提琴 I、II 来自原始扒谱，保留 84 个和弦标记；
**中提琴、大提琴仍是休止符占位，尚未编曲**。原曲速度尚未核定。
`haruhikage/haruhikage_melody.musicxml` 是原始参考，不修改。

### 日常编辑：MuseScore → AI → MuseScore

1. 在 MuseScore 保存 `.mscz`，导出未压缩、partwise 格式的 MusicXML 到
   `haruhikage/inbox/current.musicxml`。声部依次为小提琴 I、II、中提琴、大提琴；
   也可仅提供两个小提琴声部，工具会补齐休止符占位。
2. 告诉 AI 要修改的声部、小节和要求。AI 自动执行：

   ```sh
   make ai-begin       # 导入 MusicXML，再编辑 haruhikage/ly/*.ily
   make ai-finish      # 回传 MusicXML、构建预览并验证 MuseScore 导入
   ```

3. 在 MuseScore 打开 `build/haruhikage/review/haruhikage.musicxml` 审阅；
   手动修改后，再导出到上述输入路径，开始下一轮。

指定其他输入可用 `make ai-begin SOURCE="文件路径"`。新手动导出优先；
没有新导出时继承上一轮成功审阅稿，未完成的会话则安全续接。
每轮输入、日志、前后快照和独立审阅稿保存在 `build/haruhikage/cycles/`。
**只有通过检查才更新审阅文件；失败时保留会话，不交付旧稿冒充新结果。**

### 构建与编辑边界

```sh
make score       # build/haruhikage/score/quartet.pdf
make parts       # build/haruhikage/parts/{violin1,violin2,viola,cello}.pdf
make midi        # build/haruhikage/midi/quartet.midi
```

- `ly/*.ily` 是当轮 AI 编辑稿；最新 MuseScore 手动导出才是输入依据。
- 使用绝对荷兰语音名、显式时值和连续的 `% @measure N` 标记；和弦在 `chords.ily` 中编辑。
- 每件乐器仅支持一个音乐声部，小节数量固定；增删小节须在 MuseScore 完成后重新导出。
- 会话中不修改 `project.json`、`global.ily`；调号、拍号、谱号变化写入各受影响声部。
- 双音、连音及修改过的 `\after` 等结构不能安全回传，工具会报错；复杂记谱留在 MuseScore 处理。
- 未改小节保留原 XML，避免丢失和弦、力度偏移和记谱细节。

完整规则见 [`haruhikage/AGENTS.md`](haruhikage/AGENTS.md)。

### 局部交换（可选）

导出第一小提琴第 9–16 小节：

```sh
make excerpt PART=violin1 BARS=9-16
```

在 `build/haruhikage/exchange/violin1-9-16/` 打开 `edit.musicxml`，
编辑后导出为 `edited.musicxml`；保留 `baseline.musicxml` 和 `manifest.json` 不变。

```sh
make check-excerpt \
  MANIFEST=build/haruhikage/exchange/violin1-9-16/manifest.json \
  EDITED=build/haruhikage/exchange/violin1-9-16/edited.musicxml ALLOW_CHANGES=1
make prepare-return \
  MANIFEST=build/haruhikage/exchange/violin1-9-16/manifest.json \
  EDITED=build/haruhikage/exchange/violin1-9-16/edited.musicxml
```

检查通过后在 `return/` 生成候选片段和预览，**不会自动覆盖主稿**。
合并前核对 `merge.json` 中的源文件哈希，仅替换指定小节，再运行 `make score parts midi`。
选区须包含完整的延音线、连奏线和渐强弱；仅支持简单单声部乐句。
同一选区再次交换时，用 `OUTPUT=build/…` 指定新目录。

### 其他工具

```sh
make import-musicxml SOURCE=some.musicxml OUTPUT=build/import/new-score.ly
make musescore-check SOURCE=haruhikage/inbox/current.musicxml
```

单向导入保留原文件，拒绝覆盖已有输出，并记录警告及来源哈希。
MuseScore 检查使用隔离的无界面配置，不影响桌面设置。
