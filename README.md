# Scores

每部作品或练习集各用一个目录。直接编辑的谱稿放在作品目录里，生成物放在
`build/<作品目录名>/`，Galamian 使用自己的 `galamian-scales-book/build/`。

## 乐谱目录

| 作品 | 编辑入口 | 参考资料 |
| --- | --- | --- |
| 春日影 | [四重奏声部](haruhikage/ly/) | [原始扒谱](haruhikage/source/haruhikage_melody.musicxml) · [编辑流程](haruhikage/AGENTS.md) |
| LOVE 2000 | [四重奏 MuseScore 稿](love-2000/musescore/love-2000-string-quartet.mscz) · [LilyPond 总谱](love-2000/ly/score.ly) | [钢琴原谱](love-2000/source/love-2000-piano.mscz) |
| Tooi Sora He | [MuseScore 总谱](tooi-sora-he/musescore/tooi-sora-he.mscz) | Bruno Wen Li |
| 中提琴三八度大调音阶 | [LilyPond 谱稿](viola-scales/ly/viola-scales.ly) | 11 个调，16 组练习 |
| Galamian 音阶书 | [全书入口](galamian-scales-book/galamian-scales.lytex) | [三册参考谱](galamian-scales-book/source/) · [分章构建说明](galamian-scales-book/README.md) |

## 作品内的目录

按需使用以下子目录。项目配置、编辑说明和整书入口留在各自的作品目录顶层。

| 子目录 | 用途 |
| --- | --- |
| `source/` | 原始参考谱，包括 MusicXML 扒谱、MuseScore 钢琴原谱和 Galamian 各乐器的 PDF |
| `musescore/` | 可直接编辑的 MuseScore 工作稿 |
| `ly/` | LilyPond 总谱、声部和共用文件 |
| `inbox/` | 春日影每轮编辑前从 MuseScore 手动导出的 MusicXML |
| `lytex/` | Galamian 音阶书的章节和排版源码 |
| `scripts/` | 作品专用的构建和检查脚本 |

共用转换工具在 [scripts/](scripts/)，自动化测试在 [tests/](tests/)。
MuseScore 的 `.mscbackup/` 随谱稿保存在本地，Git 会忽略它。
临时文件和缓存也放在仓库内的 `build/` 下，不写入 `/tmp`。
清理时请保留 `build/haruhikage/cycles/` 中的会话快照和 `build/repository-backups/` 中的备份。

## 环境与检查

需要 Python 3.11+、uv、LilyPond（含 `musicxml2ly` 和 `lilypond-book`）。
整书还需要 LuaLaTeX、latexmk 和 ElegantBook 所用的 TeX 包。

```sh
make doctor
make check
```

`uv.lock` 固定 `python-ly==0.9.10`，uv 缓存位于 `build/cache/uv/`。
Haruhikage 源码和转换工具以 LilyPond 2.26.0 为验证基线；Galamian 源码
继续保留 2.24.4 的兼容声明。每次构建记录实际工具版本到 `tools.json`；
升级 LilyPond 或 TeX 后运行检查并审阅生成的 PDF。

## Haruhikage

`haruhikage/source/haruhikage_melody.musicxml` 是未改动的原始参考，实际包含两个小提琴声部
和和弦标记，来源记录为 Sibelius。初始转换的警告和工具版本在
`build/haruhikage/import/` 中。MuseScore 录入时同时保存 `.mscz` 和
未压缩、partwise 格式的 `.musicxml`。

日常以你在 MuseScore 中手动导出的 MusicXML 为输入，`haruhikage/ly/` 是
该轮 AI 的编辑稿：`violin1.ily`、`violin2.ily` 保留输入声部；
`viola.ily`、`cello.ily` 是 **139 小节休止符占位，尚未编曲**。
和弦材料保存在 `chords.ily`。完整往返流程将调号、拍号、谱号和速度
保留在每个声部中，`global.ily` 留空，便于保留原 MusicXML 上下文。
`project.json` 记录声部路径、乐器及工作状态。
和弦直接按原 MusicXML 的时间游标生成，保留全部 84 个标记及其小节内位置；
这避免了 `musicxml2ly` 在遇到 `backup` 时将部分和弦移到下一小节的问题。

```sh
make score       # build/haruhikage/score/quartet.pdf
make parts       # build/haruhikage/parts/{violin1,violin2,viola,cello}.pdf
make midi        # build/haruhikage/midi/quartet.midi
```

原始扒谱未核定速度；在 MuseScore 输入中设置速度后再用于正式试听。
现有和弦材料供分析参考，改编时继续核对原录音。

各声部使用绝对音高和 `% @measure N` 标记。保留标记顺序，修改指定小节
下的音乐。四个声部必须与 `project.json` 的 `measures` 数量一致。
完成占位声部后，在 MuseScore 中更新乐器名称再重新导出。

## 默认工作流：MuseScore → AI → MuseScore

1. 在 MuseScore 中修改并保存 `.mscz`，导出未压缩的
   `haruhikage/inbox/current.musicxml`。声部顺序为小提琴 I、小提琴 II、
   中提琴、大提琴；初始两小提琴谱也可以，缺少的声部会生成休止符占位。
2. 告诉 AI 需要怎样修改。仓库的 `AGENTS.md` 要求 AI **每次修改自动运行**：

   ```sh
   make ai-begin       # MusicXML → LilyPond，然后 AI 修改 ly/*.ily
   make ai-finish      # LilyPond → 完整 MusicXML，构建预览并实际检查 MuseScore 导入
   ```

3. 在 MuseScore 打开 `build/haruhikage/review/haruhikage.musicxml`，审阅、
   修改并再次导出到 `inbox/current.musicxml`。上述输入已放入初始扒谱副本，
   原始 `haruhikage/source/haruhikage_melody.musicxml` 保持不变。

你也可以提供任意位置的 MusicXML，AI 使用 `make ai-begin SOURCE="文件路径"`。
有新手动导出时优先导入它；没有新导出时继承上一轮成功的四声部审阅稿。
正在编辑的会话会继续，不会重复导入覆盖 AI 尚未完成的修改。

每轮 `build/haruhikage/cycles/<编号>/` 保存输入、导入日志、修改前后 LilyPond、
基线 MusicXML、改动小节清单和独立的 `review.musicxml`。
`haruhikage/workflow.json` 是本地会话状态，已加入 Git 忽略。
导入会替换本轮 LilyPond 编辑稿，替换前保存快照。

未经修改的小节沿用输入 XML，保留和弦、力度偏移和记谱细节；修改过的小节
通过 python-ly 回传，并恢复没有修改的力度位置。和弦单独按精确时间重新写入。
导出同时检查小节长度、转换器是否影响未改小节，以及 MuseScore 能否导入。
只有通过全部检查才更新固定审阅文件；失败时保留会话，AI 修复后重试。

当前完整回传支持每件乐器一个音乐声部、固定小节数量、绝对音高和显式时值。
双音、连音以及修改过的 `\after` 等 python-ly 不可靠的结构会明确报错，
不会悄悄删掉后继续交付。原输入中未经修改的 `\after` 力度仍完整保留。
换拍/调号写在各受影响声部内；增加或删除小节请在 MuseScore 中完成后重新导出。
每轮编辑中不要修改 `project.json` 或 `global.ily`。

## MuseScore 局部交换

示例：修改第一小提琴第 9–16 小节。

```sh
make excerpt PART=violin1 BARS=9-16
```

在 `build/haruhikage/exchange/violin1-9-16/` 中：

- `edit.musicxml`：在 MuseScore 中打开，另存 `.mscz` 并编辑；再导出 MusicXML。
- `baseline.musicxml`：导出时的音乐快照，保持原样。
- `manifest.json`：声部、小节范围、原文件 SHA-256 和工具版本，保持原样。
- `excerpt.ly`、`excerpt.pdf`：局部预览。

同一选区再次导出时使用新目录，例如：

```sh
make excerpt PART=violin1 BARS=9-16 OUTPUT=build/haruhikage/exchange/violin1-9-16-v2
```

回传的文件假设命名为 `edited.musicxml`：

```sh
make check-excerpt \
  MANIFEST=build/haruhikage/exchange/violin1-9-16/manifest.json \
  EDITED=build/haruhikage/exchange/violin1-9-16/edited.musicxml \
  ALLOW_CHANGES=1

make prepare-return \
  MANIFEST=build/haruhikage/exchange/violin1-9-16/manifest.json \
  EDITED=build/haruhikage/exchange/violin1-9-16/edited.musicxml
```

`ALLOW_CHANGES=1` 允许有意的音乐改动，但仍检查小节数、小节长度、
单一声部、跨边界延音线/连奏线，以及主稿是否已经变更。
不传这个选项适用于验证未经编辑的往返是否一致。

`prepare-return` 在交换目录的 `return/` 中生成 `candidate.ily`、
`changes.txt` 和预览 PDF。工具再导出候选稿并与回传 MusicXML 比较，
通过后才生成候选片段。审阅后，由人或 Codex 仅替换主稿相应小节；
合并前再次核对 `merge.json` 中的原文件哈希，并运行 `make score parts midi`。
**工具不会自动覆盖主稿。**

### 已验证的交换边界

普通单声部乐句、显式时值、休止符、基本力度、连奏线和闭合的延音线可交换。
选择完整乐句；延音线或连奏线跨选区时扩大范围。全局上下文目前必须
不含音符/跳过时值，调号、拍号和谱号变化写在各声部对应小节中。

`python-ly 0.9.10` 实测会错误划分部分双音和连音的 MusicXML 小节，
所以工具明确拒绝双音、`\tuplet` 和 `\times` 的反向导出。
Scheme、自定义函数、相对音高、多声部、`\after` 等复杂片段也不支持局部交换。
这些片段直接编辑 LilyPond。和弦标记在 `chords.ily` 中单独修改。
导出器出现未支持警告即终止；整个排版稿不用于反向导出。

通用的单向导入命令：

```sh
make import-musicxml SOURCE=some.musicxml OUTPUT=build/import/new-score.ly
```

转换保留原始输入，拒绝覆盖已有输出，另存警告与来源哈希。
需要比较两份完整 MusicXML 时：

```sh
uv run --locked --cache-dir build/cache/uv python -m scripts.workflow check-excerpt \
  --baseline original.musicxml --edited returned.musicxml
```

## Galamian

```sh
make book
make snippet SOURCE=galamian-scales-book/ly/01-violin/03-three-octave-scales/004-g-major-scale.ly
make chapter SOURCE=galamian-scales-book/lytex/01-violin/03-three-octave-scales.lytex
```

也可直接在 `galamian-scales-book/` 中运行相同目标，使用相对于该目录的
`SOURCE`。整书输出 `galamian-scales-book/build/book/galamian-scales.pdf`。
构建不读取个人 latexmk 配置；显式搜索当前构建目录和源目录，
字体缓存、几何探测临时文件以及版本日志均在 Galamian 的 `build/` 中。

生成一个音高材料草稿：

```sh
make -C galamian-scales-book generate-scale \
  TONIC=cis OCTAVE=3 MODE=melodic-minor CLEF=alto \
  OUTPUT=build/drafts/cis-melodic-minor.ly
```

生成器采用现有第三章的 48 音模式，保留调内拼写及旋律小调下行变化。
草稿仍须人工添加谱号转换、指法、换把和弓法。它不重写现有章节。

## 验证范围

`make check` 覆盖真实 8 小节往返、修改回传、过期主稿拒绝、无意音高变化、
错误小节长度、MusicXML 声部/和弦/offset 游标、力度和延音线，
以及不支持的双音与连音的安全拒绝。108 条现有音阶逐音核对模式与拼写。
PDF 排版、原曲和声、弦乐可演奏性以及 MuseScore 的实际手动编辑仍须审阅。
完整会话检查还覆盖 AI 音符/和弦/中提琴修改、原始力度偏移保留、输入过期拒绝，
以及 MuseScore 实际导入审阅 XML。手动 GUI 操作仍由你完成。

## MuseScore 命令行崩溃修复

此前退出码 134 出现在应用初始化，连 `--version` 都失败，尚未读取 MusicXML。
MuseScore 4.7.5 的 [Linux 启动代码](https://github.com/musescore/MuseScore/blob/v4.7.5/src/app/main.cpp#L88-L97)
在 `MU_QT_QPA_PLATFORM` 未设置时会强制 `QT_QPA_PLATFORM=xcb`。
只设置普通 Qt 的 `offscreen` 不够。项目封装同时设置两个变量，并把配置、数据、
缓存和临时目录放在 `build/`，不改你的桌面 MuseScore 设置：

```sh
make musescore-check SOURCE=haruhikage/inbox/current.musicxml
```

实测修复后原始谱的 XML 重导出保留 139 小节和 84 个和弦，并成功输出 PDF。
这项修复针对 AI 使用的无界面命令行环境；不需要对桌面 GUI 强制 offscreen。
