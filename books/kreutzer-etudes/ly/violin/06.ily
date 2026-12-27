\version "2.24.4"

% 小提琴版 王振山编订，人民音乐出版社。PDF 第 19 页。

"violin-06" = \absolute {
  \clef treble \key c \major \time 4/4
  \tempo "Moderato e sempre martellato"
  \tupletUp \tuplet 3/2 4 { c'8\accent\f g\accent e'\accent c'\accent g'\accent e'\accent c''\accent g'\accent e''\accent_4 c''\accent g''\accent e''\accent_0 } \tupletNeutral | % 1
  \plainTriplets \tuplet 3/2 4 { c'''8\accent^4 c'^\markup \italic "simile"_3 d'_0 e' f'^2 fis'^2 g'^3 a'_0 b' c'' d'' e''^0 } | % 2
  \tuplet 3/2 4 { f''!8 d'' b'' f'' d'' b' f' d' b' f' d' b } | % 3
  \tuplet 3/2 4 { g8 b c' d' ees' e' f' d' d''_1 b' g' f' } | % 4
  \tuplet 3/2 4 { e'8 c' g' e' c'' g' e'' c' a' e' c'' a' } | % 5
  \tuplet 3/2 4 { f''8 d'_0 a'_3 f' d'' a' f'' d'_0 b'_1^"I" f' d'' b' } | % 6
  \tuplet 3/2 4 { g''8 e' b' g' e''^4 b' g'' e' c'' g' e''^4 c'' } | % 7
  \tuplet 3/2 4 { a''8 f' c'' a' f''^4 c'' a'' f' d'' a'_0 f''^3 d'' } | % 8
  \tuplet 3/2 4 { b''8 g'_1 d'' b' g'' f'' e'' g'' e'' c'' c' c'' } | % 9
  \tuplet 3/2 4 { b'8 g' d'' b' g'' f'' e'' g'' e'' c'' c' c'' } | % 10
  \tuplet 3/2 4 { b'8 d''^4 b'^3 g'( d')^0 b^2 } g2 | % 11
  \tuplet 3/2 4 { g'8 g bes d' g' bes' d'' g'' a'' bes'' g'' d'' } | % 12
  \tuplet 3/2 4 { cis''8 a cis'_4 e' a'_0 cis'' e''^0 a''^1 cis''' e'''\flageolet e''^0 g'' } | % 13
  \tuplet 3/2 4 { f''8 d' f' a' d'' e'' f'' g'' gis''^2 a''^3 f'' c''! } | % 14
  \tuplet 3/2 4 { b'8 g d'_4 b g' d'_0 d'' b' g' d' g' f' } | % 15
  \tuplet 3/2 4 { e'8 c' e' g' c'' e''^0 g'' bes'' g'' e'' c'' bes' } | % 16
  \tuplet 3/2 4 { a'8 a'' g'' f'' e'' d'' c'' b'! b''! g'' e''^0 d''^2 } | % 17
  \tuplet 3/2 4 { c''8 c''' b'' a'' g'' f'' e'' d'' d'''^4_"III" b'' g'' f'' } | % 18
  \tuplet 3/2 4 { e''8 \spanBelow "IV" e'''^4\startTextSpan d'''^3 c''' b'' a'' g'' f'' f'''^4 d'''^3 b''^1 a''^4 } | % 19
  \tuplet 3/2 4 { g''8\stopTextSpan^3 d''^1 f'' e'' c' d'^0 e'^1 f' fis'^2 g' c'' b' } | % 20
  \tuplet 3/2 4 { a'8 a''^3 g'' f''! e'' d'' g'' e'' c''^1 f''^4 d''^2 b'^4 } | % 21
  \tuplet 3/2 4 { c'8^2 d' e' f' g' a' b' c'' d'' e''^1 f'' g'' } | % 22
  \tuplet 3/2 4 { \ottava 1 a''8 b'' c''' d'''^1 e''' f''' g'''^1 a'''^2 b'''^3 } c''''4^3 \ottava 0 | % 23
  \tuplet 3/2 4 { d'8_2 e' f' g' a' b' c'' d'' e'' f''^1_"V" g'' a'' } | % 24
  \tuplet 3/2 4 { \ottava 1 b''8 c''' d''' e'''^1 f''' g''' a'''^1 b'''^2 c''''^2 } d''''4^3 \ottava 0 | % 25
  \tuplet 3/2 4 { e'8_2^"IV" f' g' a' b' c'' d'' e'' f'' g''^1 a'' b'' } | % 26
  \tuplet 3/2 4 { \ottava 1 c'''8 d''' e''' f'''^1 g''' a''' b'''^1 c'''' d'''' } e''''4\flageolet \ottava 0 | % 27
  f'2(_\trill^"I" \grace { e'16 f') } g'4( g) | % 28
  \tuplet 3/2 4 { c'8 g' c'' \stemUp e''_0 \stemNeutral g''^3^"IV"[ c'''^2] e'''^4 c''' g'' e''^0 c''^2^"I" g' } | % 29
  \tuplet 3/2 4 { e'8[ c''] \stemUp e''_0 \stemNeutral g''^2^"V" c'''^1 e'''^3 g'''^4 e'''^3 c''' g'' \flagUp e''_0 c''^2^"I" } | % 30
  \tuplet 3/2 4 { g'8 \flagUp e''_0 g''^2_"V" \ottava 1 c'''^1 e'''^1 g'''^3 c''''^4 g'''^3 e''' c'''_4_"E" g''( e'') \ottava 0 } | % 31
  c''1 \bar "|." % 32
}
