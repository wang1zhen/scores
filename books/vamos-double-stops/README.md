# Vamos · 双音组合练习（中提琴版、小提琴版）

Roland Vamos 的 *Exercises for the Viola in Various Combinations of Double-Stops*（Carl Fischer，BF99）只有 14 页公开样章。本册从样章归纳规律，推导出全部练习后重排。

[样章](../../originals/vamos/BF99_Vamos_Exercises_for_Viola_sample.pdf) · [规则与生成脚本](generate.py) · [中提琴册](viola.ly) · [小提琴册](violin.ly) · [MuseScore 稿](musescore/)

本册未收录原书的前言和文字。

## 小提琴版

小提琴版用同一套规则，指法、弓法、把位和小节结构与中提琴版相同。弦组依次为 D、A，G、D 和 A、E。全部是自然音，用 C 大调，只用高音谱号，所以个别音程的大小与中提琴版不同。

[小提琴原书第 5 页](https://m.media-amazon.com/images/I/81+pbD6UXpL._SL1500_.jpg)（Pattern I，D、A 弦，第一、二把位）与推导结果目测一致，其余各页未见。

## 推导依据

以下说的是中提琴版。


- 每个把位的 24 小节结构固定，只随四个音变化。音由弦、把位和手指决定，全部是自然音。
- 目录给出七种指型的起始页，每种正好容纳 84 行，即 3 组弦 × 7 个把位 × 4 行。样章中每种指型以 G、D 弦开始，以 D、A 弦第七把位结束，中间一组应为 C、G 弦。
- 指型 VII 的指法与 II 相同，但高音弦高一级，是 1–3、2–4 指的指法八度。

用样章 PDF 矢量层中的符头逐一核对：9 页乐谱、76 行、4280 个符头，音高、时值类型和顺序全部一致。

| 内容 | 状态 |
| --- | --- |
| 样章 9 页中的练习 | 已核对 |
| 其余把位，以及全部 C、G 弦练习 | 按规律推导，原书未见 |
| 高音谱号的起点 | 推测。最高音到 a² 的把位起用高音谱号，与样章所见各页相符 |
| Index of Basic Patterns（原书第 66 页） | 按标题自拟，原书版式未见 |
| The Automatic Pilot（原书第 67 页） | 未收录，样章没有任何可供推导的内容 |

## 与原书排法不同之处

- 谱表尺寸为 20，两行运弓练习各拆成两行。
- 原书脚注对所有指型都写 3、4 指活动，1、2 指保留，与 II、IV、VII 标题下的 1、3 指保留不符。使用说明改称“活动指”和“保留指”。

## 构建

规则只在 `generate.py` 中修改。`ly/`、`viola.ly`、`violin.ly` 和 `book.json` 都由它写出。小提琴册因加线较多，另用 `layout-violin.ily` 收紧行距和页边。文件名 `NM.ily` 中 N 为指型，M 为弦组（中提琴 1 为 G、D，2 为 C、G，3 为 D、A；小提琴 1 为 D、A，2 为 G、D，3 为 A、E），`81.ily` 为指型索引。

```sh
make vamos            # build/vamos/book/viola.pdf 和 violin.pdf
make vamos-musescore  # 重导有变化的 MuseScore 稿并逐音核对
```

MuseScore 稿每页一个把位，由 `\sheetBreak` 和 `\sheetPage` 指定，这两个命令在 LilyPond 中不起作用。
