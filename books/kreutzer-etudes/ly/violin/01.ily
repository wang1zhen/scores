\version "2.24.4"

% 小提琴版 王振山编订，人民音乐出版社。PDF 第 15–16 页。
% 第 93 小节尾倚音的升 F：原书把升号印在前一音之后，按再现位置移回。

"violin-01" = \absolute {
  \clef treble \key c \major \time 4/4
  \tempo "Adagio sostenuto"
  a'1~(^2\downbow\p | % 1
  a'2.~\< a'8. e''16)_4^"D" | % 2
  e''1~(\> | % 3
  e''2 e'4^1 fis')\! | % 4
  g'1~(^2\< | % 5
  g'2.~ g'8. d''16)^4 | % 6
  d''1~(\> | % 7
  d''2 d'4^"G" e')\! | % 8
  f'1( | % 9
  e'1\< | % 10
  \slashedGrace { e'8_3\upbow } \afterGrace dis'1\trill { cis'16 dis')\! } | % 11
  e'1\> | % 12
  c''1~(^2\! | % 13
  c''2.~\< c''8. g''16)^4\! | % 14
  g''1~(\> | % 15
  g''2 g'4 a')\! | % 16
  \onString "D" bes'1~(^1\startTextSpan\< | % 17
  bes'2.~ bes'8. f''16)^3 | % 18
  f''1~(\> | % 19
  f''2 f'4^1 g')\! | % 20
  aes'1(^3 | % 21
  g'1\< | % 22
  \slashedGrace { g'8^3\downbow } \afterGrace fis'1\trill { e'16 fis')\! } | % 23
  g'1\stopTextSpan\> | % 24
  f''1(^3\p | % 25
  cis''1)^1 | % 26
  d''4(^1 e''\accent f''\accent^2 a''8 g'') | % 27
  g''2( f'') | % 28
  f''1(^3\> | % 29
  b'1)^1 | % 30
  c''4\!( d''\accent^1 e''\accent g''8 f'') | % 31
  f''2( e'')^3 | % 32
  c''1( | % 33
  c'''1)^4^"VI" | % 34
  d''8(^1 f'' a'^0 d''^3 c''4 \grace { d''32 c'' b' c'' } e''8 d'') | % 35
  c''1( | % 36
  \slashedGrace { a'8_1^"IV" } \afterGrace bes'1\trill { a'32 c'' bes') } | % 37
  a'1(\< | % 38
  a''2^4 cis'')^1_\fing "(2)"\> | % 39
  d''1(\! | % 40
  \slashedGrace { b'!8 } \afterGrace c''!1\trill { b'32 d'' c'') } | % 41
  b'1(\< | % 42
  b''2^4^"A" dis'')^1\> | % 43
  e''1~(\p | % 44
  e''1 | % 45
  f''4 b'^1 e'' a')^0 | % 46
  d''4(^3 f' e' a'^2 | % 47
  f'4 d' b^1 e') | % 48
  \slashedGrace { a8\=1( } a'1\=1)~(^2\< | % 49
  a'2.~ a'8. e''16)^4 | % 50
  e''1~(\> | % 51
  e''2 e'4^1 fis')\! | % 52
  g'1~(^2\< | % 53
  g'2.~ g'8. d''16)^4 | % 54
  d''1~(\> | % 55
  d''2 d'4^"G" e')\! | % 56
  f'1(\< | % 57
  e'1 | % 58
  \slashedGrace { e'8_3\upbow } \afterGrace dis'1\trill { cis'16\! dis') } | % 59
  e'1\> | % 60
  f'1(\> | % 61
  gis1) | % 62
  b'1(^4^"G"\> | % 63
  gis1) | % 64
  f''2(^3\> e''4^3 d'' | % 65
  c''4 a' f' b')\! | % 66
  e'4.(_1 fis'8_1 \slashedGrace { a'8 } \afterGrace gis'2_\trill { fis'16 gis') } | % 67
  a'1~(_2\p\< | % 68
  a'2.~ a'8. f''16)^4^"VI" | % 69
  f''1~\> | % 70
  f''2 \tuplet 6/4 { e''16\!(^4 d'' c'' b'^2 a' gis'_3 } \tuplet 6/4 { f'16 e' d' c'_3 b a) } | % 71
  gis1~( | % 72
  gis2.~\< gis8. b''16)^4^"A" | % 73
  b''1~\> | % 74
  b''2 \tuplet 6/4 { a''16\!( gis''^3 f'' e'' d''^3 c'' } \tuplet 7/4 { b'16 a' gis'_4 f' e' d' c') } | % 75
  b1~( | % 76
  b2.~\< b8.\! f'''16)^4 | % 77
  f'''1~\> | % 78
  f'''2 e'''32(^4 d''' c'''\! b'' a''^3 gis'' f'' e'' d'' c'' b' a' gis'_4 f' e' d')_0 | % 79
  c'2(_2 \slashedGrace { d'8_3 } \afterGrace cis'2_\trill { b16 cis' } | % 80
  d'2_\trill_2^\upbow \grace { cis'16 d' } \afterGrace dis'2_\trill { cis'16 dis') } | % 81
  e'1\downbow\fermata | % 82
  f'2(^2\upbow\< a'^2 | % 83
  bes'2^1^"V" d'')^3\! | % 84
  f''2(^4\> \afterGrace a'_\trillFlat_2 { g'16 a' } | % 85
  bes'1)\! | % 86
  e'2(_1^"I"\< gis'_1 | % 87
  a'2 c'')^2\! | % 88
  e''2(\> \afterGrace g'_\trill_2 { fis'16 g' } | % 89
  a'1)\! | % 90
  d'1~^2 | % 91
  d'8 f'!(_2\< bes' d'' f'' bes'' d'''^2 f''') | % 92
  e'''2\> \afterGrace gis''(\trill_2^"I" { fis''16 gis'')\! } | % 93
  a''1~(^2\< | % 94
  a''2.~ a''8. dis'''16)^2\! | % 95
  dis'''1~(\startTrillSpan | % 96
  \afterGrace dis'''1 { cis'''16\stopTrillSpan dis''') } | % 97
  e'''1~\> | % 98
  e'''2 \tuplet 6/4 { d'''!16(^4 c''' b''\! a'' gis''^2 f'' } \tuplet 7/4 { e''16 d'' c'' b' a' gis'^4 f') } | % 99
  e'2( fis'32[ gis' a' b' c'' d'' e'' fis''] \tuplet 3/2 { gis''16[ a''^1 b''] } c'''32[ b'' a'' d''']) | % 100
  \slashedGrace { c'''8(\=1( } \afterGrace b''1\=1)\trill { a''16 c''' b'') } | % 101
  a''1~(\< | % 102
  a''2.~ a''8. dis'''16)^2\! | % 103
  dis'''1~(\startTrillSpan | % 104
  \afterGrace dis'''1 { cis'''16\stopTrillSpan dis''') } | % 105
  e'''1~\> | % 106
  e'''2 \tuplet 6/4 { d'''!16(^4 c''' b''\! a'' gis'' f'' } \tuplet 7/4 { e''16 d'' c'' b' a' gis' f') } | % 107
  e'2.~( e'8. fis'16^1 | % 108
  \slashedGrace { a'8 } \afterGrace gis'1\trill { fis'16 gis') } | % 109
  a'1~( | % 110
  a'1 | % 111
  a2) r | % 112
  \bar "|."
}
