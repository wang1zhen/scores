# Scores

改编作品放在 `arrangements/`，独立练习放在 `studies/`，教材放在 `books/`。
作品按目录名选择，新增作品时请使用唯一的英文短名。以下命令均从仓库根目录运行。

## 乐谱目录

| 作品 | 编辑入口 | 参考资料 |
| --- | --- | --- |
| 春日影 | [四重奏声部](arrangements/haruhikage/ly/) | [审阅存档](arrangements/haruhikage/musescore/haruhikage.musicxml) · [编辑与排练说明](arrangements/haruhikage/README.md) |
| LOVE 2000 | [四重奏 MuseScore 稿](arrangements/love-2000/musescore/love-2000-string-quartet.mscz) · [LilyPond 总谱](arrangements/love-2000/ly/score.ly) | [钢琴原谱](arrangements/love-2000/source/love-2000-piano.mscz) · [编辑说明](arrangements/love-2000/README.md) |
| Tooi Sora He | [管弦乐原谱](arrangements/tooi-sora-he/musescore/tooi-sora-he.mscz) | Bruno Wen Li |
| Tooi Sora He（小提琴、中提琴与钢琴） | [MuseScore 稿](arrangements/tooi-sora-he/musescore/tooi-sora-he-violin-viola-piano.mscz) | [编配与排练说明](arrangements/tooi-sora-he/README.md) |
| 夜蝶（小提琴与中提琴） | [MuseScore 二重奏](arrangements/yedie/musescore/yedie.mscz) · [LilyPond 总谱与分谱](arrangements/yedie/ly/score.ly) | [钢琴原谱](originals/夜蝶/980010.pdf) · [排练与编译说明](arrangements/yedie/README.md) |
| Moto Perpetuo（中提琴版） | [LilyPond 谱稿](studies/moto-perpetuo/ly/moto-perpetuo.ly) · [MuseScore 稿](studies/moto-perpetuo/musescore/moto-perpetuo.mscz) | [参考谱与编译说明](studies/moto-perpetuo/README.md) · [版本对照](studies/moto-perpetuo/source/comparison.md) |
| 中提琴三八度大调音阶 | [LilyPond 谱稿](studies/viola-scales/ly/viola-scales.ly) | 11 个调，16 组练习 |
| Kreutzer 练习曲 42 首（小提琴版、中提琴版） | [小提琴册](books/kreutzer-etudes/violin.ly) · [中提琴册](books/kreutzer-etudes/viola.ly) · [MuseScore 稿](books/kreutzer-etudes/musescore/) | [编辑说明](books/kreutzer-etudes/README.md) · [待确认的疑似误印](books/kreutzer-etudes/REVIEW.md) |
| Bach 大提琴组曲（中提琴版） | [LilyPond 合册](books/bach-cello-suites/viola.ly) · [MuseScore 稿](books/bach-cello-suites/musescore/) | [编辑说明](books/bach-cello-suites/README.md) · [待确认的疑似误印](books/bach-cello-suites/REVIEW.md) |
| Paganini 随想曲 24 首（中提琴版） | [LilyPond 合册](books/paganini-caprices/viola.ly) · [MuseScore 稿](books/paganini-caprices/musescore/) | [编辑说明](books/paganini-caprices/README.md) · [待确认的疑似误印](books/paganini-caprices/REVIEW.md) |
| Vamos 双音组合练习（小提琴版、中提琴版，据样章推导） | [生成规则](books/vamos-double-stops/generate.py) · [小提琴册](books/vamos-double-stops/violin.ly) · [中提琴册](books/vamos-double-stops/viola.ly) · [MuseScore 稿](books/vamos-double-stops/musescore/) | [推导依据与未收录内容](books/vamos-double-stops/README.md) |
| Trott 旋律双音练习曲第一、二册（小提琴版、中提琴版） | [小提琴册](books/trott-double-stops/violin.ly) · [中提琴册](books/trott-double-stops/viola.ly) · [MuseScore 稿](books/trott-double-stops/musescore/) | [编辑说明](books/trott-double-stops/README.md) · [待确认的疑似误印](books/trott-double-stops/REVIEW.md) |
| Galamian 音阶书 | [全书入口](books/galamian-scales-book/galamian-scales.lytex) | [三册参考谱](books/galamian-scales-book/source/) · [分章构建说明](books/galamian-scales-book/README.md) |

## PDF 发布

每次推送分支或标签都会触发 GitHub Actions，也可手动运行。CI 并行执行回归测试、322 份独奏 MuseScore 稿的逐音核对，以及三组谱册的编译。全部通过后，在 [Releases](https://github.com/wang1zhen/scores/releases) 中创建一条正式发布，保留此前版本。标签使用 UTC 时间、提交短哈希和工作流运行编号。

[最新发布](https://github.com/wang1zhen/scores/releases/latest) 包含：

- Galamian 音阶书合订本，以及小提琴、中提琴、大提琴三个分册
- Kreutzer 练习曲小提琴版和中提琴版、Bach 组曲中提琴版、Paganini 随想曲中提琴版、Vamos 双音组合练习小提琴版和中提琴版、Trott 旋律双音练习曲小提琴版和中提琴版
- Moto Perpetuo 中提琴版
- 夜蝶和 Tooi Sora He 的总谱及小提琴、中提琴分谱

文件名和来源见 [release_files.py](.github/release_files.py)，LilyPond 与 MuseScore 的版本固定在 [install-tools.sh](.github/install-tools.sh)。

## 作品内的目录

按需使用以下子目录。项目配置、编辑说明和整书入口留在各自的作品目录顶层。

| 子目录 | 用途 |
| --- | --- |
| `source/` | 原始参考谱，包括 MusicXML 扒谱、MuseScore 钢琴原谱和 Galamian 各乐器的 PDF |
| `musescore/` | 可直接编辑的 MuseScore 工作稿、经确认的 MusicXML 存档 |
| `ly/` | LilyPond 总谱、声部和共用文件 |
| `inbox/` | 本地手动导出的 `current.musicxml`，Git 忽略 |
| `references/` | 音视频清单及本地参考媒体 |
| `lytex/` | Galamian 音阶书的章节和排版源码 |
| `scripts/` | 作品专用的构建和检查脚本 |

[原谱档案](originals/) 保留原文件名和文件内容。项目的 `source/` 存放排谱时实际使用的参考版本。
[通用转换工具](scripts/common/) 负责 MusicXML、LilyPond 和 MuseScore，根目录的 [scripts/](scripts/) 管理项目、编辑会话和构建。[tests/](tests/) 存放回归测试，[reports/](reports/) 存放复核报告和问题复现资料。

## GTM 系列规范

独奏谱册默认使用 [GTM 共用封面](books/shared/cover-style.tex)。另有设计要求的谱册沿用指定风格，Galamian 合订本和各分册保留提琴插画封面。

### 书名与版本

- 作曲家单独署全名，保留原文拼写和重音符号。英文书名在前，中文书名在后。沿用原作名称、原编制、曲数和作品编号，英文使用标题大小写。
- 中提琴改编的谱册调用 `\ViolaEdition`。英文书名下另起一行写 **(arranged for Viola)**，中文书名下统一写 **中提琴版**。原编制版本不加改编说明。封面、扉页和书目使用相同的版本称呼。
- 封面只列系列名、作曲家、书名、版本和标志。编订者署名、来源和练习提示移植说明放在前言或编辑说明中。

| 作曲家 | 英文书名 | 中文书名 | 版本 |
| --- | --- | --- | --- |
| Rodolphe Kreutzer | 42 Etudes for Violin Solo | 克莱采尔小提琴练习曲 42 首（随想曲） | 小提琴版 |
| Rodolphe Kreutzer | 42 Etudes for Violin Solo | 克莱采尔练习曲 42 首 | 中提琴版 |
| Johann Sebastian Bach | Six Suites BWV 1007–1012 for Violoncello Solo | 巴赫六首无伴奏组曲 | 中提琴版 |
| Niccolò Paganini | 24 Caprices for Violin Solo, Op. 1 | 帕格尼尼二十四首随想曲 | 中提琴版 |
| Roland Vamos | Exercises for the Viola in Various Combinations of Double-Stops | 瓦莫斯中提琴双音组合练习 | 中提琴版 |
| Roland Vamos | Exercises for the Violin in Various Combinations of Double-Stops | 瓦莫斯小提琴双音组合练习 | 封面不标 |
| Josephine Trott | Melodious Double-Stops for Violin | 特罗特旋律双音练习曲 | 封面不标 |
| Josephine Trott | Melodious Double-Stops for Violin | 特罗特旋律双音练习曲 | 中提琴版 |

### 封面与内页

- 上部约占三成，底色从淡奶黄渐变至白色。左上写 **Good Techniques in Music**，右上放金黄色粗体 **GTM**，作曲家姓名排在分界线上方。
- 下部用金黄色底，英文书名用深色窄体大字，中文用较小的橄榄色字。右下放 [WTFPL 标志](books/shared/wtfpl.png) 和 WTFPL 字样。左侧竖条自上而下分为白、金黄、浅黄三段，用细线分隔。
- 每册附简洁的可跳转目录，省略读图和点击操作说明。页眉页脚只保留必要的英文短标题和页码。
- 修改共用模板后运行 `make kreutzer bach paganini vamos trott`，检查八册封面、扉页（如有）、目录跳转和 PDF 标题。

## 环境与检查

- Python 3.11+、uv、LilyPond（含 `musicxml2ly`、`lilypond-book`）。
- Galamian 总册和分册使用 LuaLaTeX、latexmk 和 ElegantBook 所需的 TeX 包。
- `make kreutzer bach paganini vamos trott` 构建八册独奏谱，另需 Poppler、XeLaTeX、xeCJK、pdfpages、TikZ、TeX Gyre 及 Noto Serif/Sans CJK SC。系列标题优先用 Impact，未安装时使用粗体无衬线字体。
- 共用工具和教材以 LilyPond 2.24.4 为兼容基线。
  Python 依赖由 `uv.lock` 固定，构建时记录工具版本到 `tools.json`。

```sh
make doctor      # 查看核心工具版本
make check       # 往返转换测试与教材全部章节检查
make solo-check  # 从 322 份独奏 MuseScore 稿读回音符，与 LilyPond 源逐音核对
```

自动检查不替代 PDF 排版、原曲和声、试听及弦乐可演奏性的人工审阅。

项目级技能 `lilypond-workbench` 通过 `.opencode/skills/` 中的软链接加载，
需在本仓库旁保留 `../lilypond-workbench/`。用于辅助检查，不替代 Haruhikage 的往返流程。

## 四重奏

`PROJECT` 默认为 `haruhikage`，也可指定 `love-2000`。总谱、分谱、MIDI 及审阅稿分别在 `build/<作品名>/{score,parts,midi,review}/`。
其他作品按索引直接打开谱稿。

```sh
make score parts midi
make score parts midi PROJECT=love-2000
make ai-begin PROJECT=love-2000   # 可追加 SOURCE="文件路径"
# 编辑对应作品 ly/*.ily 后运行
make ai-finish PROJECT=love-2000
```

导入先检查新导出的 `inbox/current.musicxml`、有改动的人工输入和最近一次通过检查的审阅稿。首次导入的来源见各作品说明。局部交换和单向转换示例见 [春日影说明](arrangements/haruhikage/README.md)。

## 安全清理

```sh
make clean DRY_RUN=1          # 预览默认项目将清理的文件
make clean PROJECT=love-2000  # 仅移除该项目可重建的预览和日志
make clean-cache              # 清理根目录和教材的 build/cache/
```

临时文件和缓存都放在仓库内的 `build/` 中。不要整体删除 `build/` 或执行全量忽略文件清理。
历次校对的脚本、截图和识别结果归档在 `build/archive/` 和教材的 `build/archive/`，移动前后的路径见 `build/archive/MOVED.tsv`。
保留 `archive/`、`cycles/`、`review/`、`exchange/`、人工输入、分析资料、`build/repository-backups/` 和各作品的 `workflow.json`。
MuseScore 的 `.mscbackup/`、本地会话、参考音视频及构建产物不进入 Git。

## Galamian 音阶练习书

使用 LilyPond、LuaLaTeX 和 ElegantBook 排版，面向小提琴、中提琴和大提琴。
全书包含前言和三个乐器各 14 章。

```sh
make book      # 合订本和三份乐器分册
make volumes   # 仅生成小提琴、中提琴、大提琴分册
make snippet SOURCE=books/galamian-scales-book/ly/01-violin/03-three-octave-scales/004-g-major-scale.ly
make chapter SOURCE=books/galamian-scales-book/lytex/01-violin/03-three-octave-scales.lytex
```

PDF 输出到 `books/galamian-scales-book/build/book/`。合订本为 `galamian-scales.pdf`，
分册为 `galamian-scales-violin.pdf`、`galamian-scales-viola.pdf` 和 `galamian-scales-cello.pdf`。
每册含彩色外封、黑白内封、前言、独立目录及该乐器的 14 章。双面印刷时，内封、前言和目录均从右页开始。

音阶草稿生成、排版结构等详见 [Galamian README](books/galamian-scales-book/README.md)。
