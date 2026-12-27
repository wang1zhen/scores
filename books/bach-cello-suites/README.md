# Bach · 大提琴组曲 BWV 1007–1012（中提琴版）

依据人民音乐出版社的扫描谱重排，王昌海改编、编订。不含原书前言。

[扫描谱](../../originals/bach-cello-suites/Bach-Cello-Suite-1007-1012-arr-viola.pdf) · [LilyPond 合册](viola.ly) · [MuseScore 稿](musescore/viola/) · [待确认的疑似误印](REVIEW.md)

六套组曲共 42 个乐章，含指法、弓法、力度和表情术语。第六组曲照原书改为 G 大调。

成书第 1 页为双语封面，第 2 页为可跳转的目录，按组曲和乐章列出 42 个条目。正文从 PDF 第 3 页起单独编号。直接编译 LilyPond 入口仅生成正文。

## 源文件

`ly/viola/SM.ily` 是唯一的编辑入口，每行一小节。S 是组曲号，M 是乐章号：1 前奏曲、2 阿列曼德、3 库朗特、4 萨拉班德、5 和 6 为成对的小步舞曲、布列或加沃特、7 吉格。
例如第三组曲的萨拉班德是 `34.ily`，对应 `musescore/viola/suite-3/4-sarabanda.mscz`。

```sh
make bach            # build/bach/book/viola.pdf
make bach-musescore  # 重导有变化的 MuseScore 稿并逐音核对，ALL=1 时全部重导
```

谱表尺寸、语法范围和核对方式与 [Kreutzer](../kreutzer-etudes/README.md) 相同，共用 [solo.ily](../shared/solo.ily) 和 [solo_export.py](../../scripts/common/solo_export.py)。

## 与原书排法不同之处

- 跨声部的连线（第四组曲布列之二第 2、10 小节）只在 LilyPond 稿中，MuseScore 稿没有。
- 印在和弦左侧的指法改排在上方，带括号的弓号用文字表示。
- 印在终止线上的延长记号移到最后一音。
