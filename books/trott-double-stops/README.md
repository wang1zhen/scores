# Trott · 旋律双音练习曲（小提琴版、中提琴版）

Josephine Trott 的 *Melodious Double-Stops for Violin* 第一册（30 首）和第二册（28 首，第一把位），据 G. Schirmer 合订本重排。

[原谱](../../originals/trott/Trott-Melodious-Double-Stops-Violin.pdf) · [小提琴册](violin.ly) · [中提琴册](viola.ly) · [MuseScore 稿](musescore/) · [待确认的疑似误印](REVIEW.md)

## 核对

音高和时值由两次独立的自动识别与谱稿逐音比对，不一致处看原谱裁定。之后按原书换行重排，与扫描逐行上下对照，核对了连线、弓法、指法、力度和文字。

## 中提琴版

中提琴版由小提琴版整体移低纯五度得到，用中音谱号。四根弦一一对应，指法、弓法、空弦和泛音都不变。

## 与原书排法不同之处

- 每首都在一页之内，练习时不用翻页。谱表尺寸为 20。
- 指法统一放在音符上下方。一组双音上下各有一条保留线时，只画一条，另一指写成普通数字。
- 双音上下各画一条的连线合为一条。第一册第 30 首下方的第二套弓法只在与上方不同时标出，*simile* 只标一处。
- 第二册第 10 首的附点和楔形表示两种奏法，谱中只画附点，文字保留 *1) staccato* 和 *2) lift bow*。
- 略去重复的法文说明，*l.h.*（*m.g.*）只写 *l.h.*。左手拨弦的脚注略去，符号 + 照录。
- 四分音符上的实心菱形泛音改为普通符头加圆圈。
- 每首都以终止线结束。

## 构建

只改 `ly/violin/`。`ly/viola/`、`violin.ly`、`viola.ly` 和 `book.json` 由 `generate.py` 写出，每页从哪首开始也在其中指定。文件名首位为册号，后两位为曲号。

```sh
make trott            # build/trott/book/violin.pdf 和 viola.pdf
make trott-musescore  # 重导有变化的 MuseScore 稿并逐音核对
```
