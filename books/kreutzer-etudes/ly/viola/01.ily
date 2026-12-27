\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 6 页。
% 第 18 小节：原书附点与短音颠倒，按各同类小节改为附点八分音符加十六分音符。
% 第 19–20 小节：原书漏印的延音线按同类小节补出。

"viola-01" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 4/4
  \tempo "Adagio sostenuto"
  \onString "G" d'1~(^2\startTextSpan | % 1
  d'2.~\< d'8. a'16)^4 | % 2
  a'1~(\> | % 3
  a'2 a4_1 b)\! | % 4
  c'1~(^2\< | % 5
  c'2.~ c'8. g'16)^4 | % 6
  g'1~(\> | % 7
  g'2 g4_0 a)\!\stopTextSpan | % 8
  bes1( | % 9
  a1\< | % 10
  \slashedGrace { a8_3 } \afterGrace gis1\trill { fis16 gis)\! } | % 11
  a1\> | % 12
  f'1~(^2^"D"\< | % 13
  f'2.~ f'8. c''16)^4 | % 14
  c''1~(\> | % 15
  c''2 c'4 d')\! | % 16
  ees'1~(^1^"G"\< | % 17
  ees'2.~ ees'8. bes'16)^4 | % 18
  bes'1~(\> | % 19
  bes'2 bes4_1 c')\! | % 20
  des'1( | % 21
  c'1\< | % 22
  \slashedGrace { c'8_3 } \afterGrace b1\trill { a16 b)\! } | % 23
  c'1^2\> | % 24
  bes'1(^4\p | % 25
  fis'1)^1 | % 26
  g'4( a'^1 bes' d''8 c'') | % 27
  c''2( bes') | % 28
  a'1(\> | % 29
  e'1)^1 | % 30
  f'4(\! g'^1 a' c''8 bes') | % 31
  bes'2( a') | % 32
  \onString "D" f'1(^1\startTextSpan | % 33
  f''1)^4 | % 34
  g'8(^1 bes' d'^0 g'^3 f'4 \grace { g'32 f' e' f' } a'8 g') | % 35
  f'1( | % 36
  \slashedGrace { d'8 } \afterGrace ees'1\trill { d'32 f' ees') } | % 37
  d'1(\< | % 38
  d''2^4\! fis')^2\> | % 39
  g'1(\! | % 40
  \slashedGrace { e'!8 } \afterGrace f'!1\trill { e'32 g' f') } | % 41
  e'1(\< | % 42
  e''2^4\! gis')^1\>\stopTextSpan | % 43
  a'1~(\p | % 44
  a'1 | % 45
  bes'4 e'^1 a'^4 d')^0 | % 46
  g'4(^3 bes a d'^2 | % 47
  bes4 g e^1 a) | % 48
  \slashedGrace { d8\=1( } d'1\=1)~(^2\< | % 49
  d'2.~ d'8. a'16)^4^"G" | % 50
  a'1~(\> | % 51
  a'2 a4^1 b)\! | % 52
  c'1~(^2\< | % 53
  c'2.~ c'8. g'16)^4 | % 54
  g'1~(\> | % 55
  g'2 g4_0 a)\! | % 56
  bes1(\< | % 57
  a1 | % 58
  \slashedGrace { a8_3 } \afterGrace gis1\trill { fis16 gis)\! } | % 59
  a1\> | % 60
  bes1(\> | % 61
  cis1) | % 62
  e'1(^3^"G"\> | % 63
  cis1) | % 64
  bes'2(^3\> a'4^3 g' | % 65
  f'4 d' bes e')\! | % 66
  a4.(_1 b8_1 \slashedGrace { d'8 } \afterGrace cis'2\trill { b16 cis') } | % 67
  d'1~(^2\p\< | % 68
  d'2.~ d'8. bes'16)^4^"G" | % 69
  bes'1~\> | % 70
  bes'2 \tuplet 6/4 { a'16(^4\! g' f' e' d'^2 cis' } \tuplet 6/4 { bes16_2 a g_0 f e d) } | % 71
  cis1~( | % 72
  cis2.~\< cis8. e''16)^4^"D" | % 73
  e''1~\> | % 74
  e''2 \tuplet 6/4 { d''16(\! cis'' bes' a'^2 g' f' } \tuplet 7/4 { e'16 d' c' bes_2 a g_0 f) } | % 75
  e1~( | % 76
  e2.~\< e8. bes''16)^4 | % 77
  bes''1~\> | % 78
  bes''2 a''32(^4 g'' f'' e'' d''^3 cis''\! bes' a' g' f' e' d'_4 cis' bes a g) | % 79
  f2(\=1(_2 \slashedGrace { g8 } \afterGrace fis2\trill { e16 fis) } | % 80
  g2(\trill_2 \grace { fis16 g } \afterGrace gis2\trill { fis16 gis)\=1) } | % 81
  a1\fermata | % 82
  bes2(\downbow^2^"G"\< d'^2 | % 83
  ees'2^1^"G" g')^3\! | % 84
  bes'2(^4\> \afterGrace d'^\trillFlat^2 { c'16 d' } | % 85
  ees'1) | % 86
  a2(_1\< cis'^1 | % 87
  d'2 f')^2^"G"\! | % 88
  a'2(\> \afterGrace cis'^2\trill { b16 cis' } | % 89
  d'1)\! | % 90
  g1~(_0 | % 91
  g8 bes!\< ees' g'^1 bes' ees'' g''^2 bes'') | % 92
  a''2(\> \afterGrace cis''^2\trill^"A" { b'16 cis'')\! } | % 93
  d''1~(^1\< | % 94
  d''2.~ d''8. gis''16)^2\! | % 95
  gis''1~\startTrillSpan | % 96
  \afterGrace gis''1( { fis''16\stopTrillSpan gis'') } | % 97
  a''1~\> | % 98
  a''2 \tuplet 6/4 { g''!16(\! f'' e''^2 d'' cis''^2 bes' } \tuplet 7/4 { a'16 g' f' e' d'^0 cis'^4 bes) } | % 99
  a2( b32 cis' d'\< e' f' g' a' bes' cis'' d''^1 e'' f'' \tuplet 3/2 { e''16 d'' g'')\! } | % 100
  \slashedGrace { f''8\=1( } \afterGrace e''1\=1)(\trill\> { d''16\! f'' e'') } | % 101
  d''1~(\< | % 102
  d''2.~ d''8. gis''16)^2\! | % 103
  gis''1~\startTrillSpan | % 104
  \afterGrace gis''1( { fis''16\stopTrillSpan gis'') } | % 105
  a''1~(\> | % 106
  a''2 \tuplet 6/4 { g''!16 f'' e''^2 d'' cis''^2 bes' } \tuplet 7/4 { a'16 g' f' e'\! d'^0 cis'^4 bes) } | % 107
  a2.~(\< a8. b16_1 | % 108
  \slashedGrace { d'8 } \afterGrace cis'1\trill { b16 cis')\! } | % 109
  d'1~(\> | % 110
  d'1 | % 111
  d2)\! r | % 112
  \bar "|."
}
