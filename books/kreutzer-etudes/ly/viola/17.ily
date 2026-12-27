\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 29–30 页。

"viola-17-bowings" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." g'16[( a' g' a' g'8 fis'] e'16[ fis' e' fis' e'8 d']) \bar "||"
  \mark \markup \small \bold "2." \hiddenTime 2/4 g'32( a' g' a' g' a' g' fis' e' fis' e' fis' e' fis' e' d') \bar "||"
  \mark \markup \small \bold "3." \hiddenTime 4/4 a'16( g' a' g' a' g' fis'8 fis'16 e' fis' e' fis' e' d'8) \bar "||"
}

"viola-17" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 4/4
  \tempo "Moderato"
  g'8.(^\trill_3\f fis'16 e'8.^\trill_3 d'16) c'8.(^\trill_3 b16 a8.^\trill_3 g16) | % 1
  \grace { fis16( } \afterGrace g2^\trill { fis16 a g) } fis2 | % 2
  a'8.(^\trill_2 g'16 fis'8.^\trill_2 e'16) d'8.(^\trill_2 c'16 b8.^\trill_2 a16) | % 3
  \grace { g16( } \afterGrace a2^\trill { g16 b a) } g2 | % 4
  d''8.(^\trill c''16 b'8.^\trill_3 a'16) g'8.(^\trill_3 fis'16 e'8.^\trill_3 d'16) | % 5
  c''8.(^\trill_2 b'16 a'8.^\trill_2 g'16) fis'8.(^\trill_2 e'16 d'8.^\trill_2 c'16) | % 6
  b'8.(^\trill_3 a'16 g'8.^\trill_3 fis'16) e'8.(^\trill_3 d'16 c'8.^\trill_3 b16) | % 7
  \grace { a16( } \afterGrace b2^\trill { a16 c' b) } a2 | % 8
  a'8.(^\trill_2 g'16 fis'8.^\trill_2 e'16) d'8.(^\trill_2 c'16 b8.^\trill_2 a16) | % 9
  b'8.(^\trill_3 a'16 g'8.^\trill_3 fis'16) e'8.(^\trill_3 d'16 c'8.^\trill_3 b16) | % 10
  c''8.(^\trill_2 b'16 a'8.^\trill_2 g'16) fis'8.(^\trill_2 e'16 d'8.^\trill_2 c'16) | % 11
  d''8.(^\trill_3 c''16 b'8.^\trill_3 a'16) g'8.(^\trill_3 fis'16 e'8.^\trill_3 d'16) | % 12
  e''8.(^\trill_2 d''16 c''8.^\trill_2 b'16) a'8.(^\trill_2 g'16 fis'8.^\trill_2 e'16) | % 13
  d'8.(^\trill_2 c'16 b8.^\trill_2 a16) g8.(^\trill_2 fis16 e8.^\trill_2 d16) | % 14
  c16( e) g\tenuto c'\tenuto e'\tenuto g'\tenuto c''\tenuto e''\tenuto d''4( \afterGrace fis'\trill { e'16 fis') } | % 15
  g'8^1 g''16\tenuto d''\tenuto b'\tenuto g'\tenuto d'\tenuto^2_0 b\tenuto^4_2 g2 | % 16
  e''8.(^\trill_2 d''16 c''8.^\trill_2 b'16) a'8.(^\trill_2 g'16 fis'8.^\trill_2 e'16) | % 17
  \grace { dis'16(_1 } \afterGrace e'2^\trill_2 { dis'16 fis' e') } dis'2 | % 18
  fis''8.(^\trill_3 e''16 dis''8.^\trill_3 c''16) b'8.(^\trill_3 a'16 g'8.^\trill_3 fis'16) | % 19
  \grace { e'16( } \afterGrace fis'2^\trill { e'16 g' fis') } e'2 | % 20
  b'8.(^\trill a'16 g'8.^\trill fis'16) e'8.(^\trill d'16 c'8.^\trill b16) | % 21
  a'8.(^\trill g'16 fis'8.^\trill e'16) dis'8.(^\trill c'16 b8.^\trill a16) | % 22
  g'8.(^\trill fis'16 e'8.^\trill d'16) c'8.(^\trill b16 a8.^\trill g16) | % 23
  \grace { fis16( } \afterGrace g2^\trill { fis16 a g) } fis2 | % 24
  fis'8.(^\trill_2 e'16 dis'8.^\trill_2 c'16) b8.(^\trill_2 a16 g8.^\trill_2 fis16) | % 25
  g'8.(^\trill_3 fis'16 e'8.^\trill_3 d'!16) c'8.(^\trill_3 b16 a8.^\trill_3 g16) | % 26
  a'8.(^\trill_2 g'16 fis'8.^\trill_2 e'16) dis'8.(^\trill_2 c'16 b8.^\trill_2 a16) | % 27
  b'8.(^\trill_3 a'16 g'8.^\trill_3 fis'16) e'8.(^\trill_3 d'!16 c'8.^\trill_3 b16) | % 28
  c''8.(^\trill_2 b'16 a'8.^\trill_2 g'16) fis'8.(^\trill_2 e'16 dis'8.^\trill_2 c'16) | % 29
  b8.(^\trill_2 a16 g8.^\trill_2 fis16) e16(_2 g b e' g' b' e'' d'') | % 30
  c''16( b' a' g' fis' a'^2 b' c'') \grace { e'16(_1 } \afterGrace fis'2^\trill { e'16 g' fis') } | % 31
  e'8 e''16\tenuto b'\tenuto g'\tenuto e'\tenuto b\tenuto g\tenuto e2 | % 32
  \clearScript g'8.\=1(_(^\trill fis'16 \clearScript e'8.^\trill_3 d'16) \clearScript c'8._(^\trill_3 b16 \clearScript a8.^\trill_3 g16)\=1) | % 33
  \clearScript b'8.\=1(_(^\trill_3 a'16 \clearScript g'8.^\trill_3 fis'16) \clearScript e'8._(^\trill_3 d'16 \clearScript c'8.^\trill_3 b16)\=1) | % 34
  \clearScript d''8.\=1(_(^\trill_3 c''16 \clearScript b'8.^\trill_3 a'16) \clearScript g'8._(^\trill_3 f'!16 \clearScript e'8.^\trill_3 d'16)\=1) | % 35
  \clearScript c''8.\=1(_(^\trill_2 b'16 \clearScript a'8.^\trill_2 g'16) \clearScript f'!8._(^\trill_2 e'16 \clearScript d'8.^\trill_2 c'16)\=1) | % 36
  \clearScript a'8.\=1(_(^\trill_2 gis'16 \clearScript fis'!8.^\trillSharp_2 e'16) \clearScript d'8._(^\trill_2 cis'16 \clearScript b8.^\trillSharp_2 a16)\=1) | % 37
  \clearScript cis''8.\=1(_(^\trill_2 b'16 \clearScript a'8.^\trill_2 gis'16) \clearScript fis'8._(^\trillSharp_2 e'16 \clearScript d'8.^\trill_2 cis'16)\=1) | % 38
  \clearScript e''8.\=1(_(^\trill_2 d''16 \clearScript cis''8.^\trill_2 b'16) \clearScript a'8._(^\trill_2 g'!16 \clearScript fis'8.^\trill_2 e'16)\=1) | % 39
  \clearScript d''8.\=1(_(^\trill_3 cis''16 \clearScript b'8.^\trillSharp_3 a'16) \clearScript g'8._(^\trill_3 fis'16 \clearScript e'8.^\trill_3 d'16)\=1) | % 40
  c''!8.(^\trill_2^"A" b'16 a'8.^\trill_2 g'16) fis'8.(^\trill_2 e'16 d'8.^\trill_2 c'16) | % 41
  b8.(^\trill_2 c'16_1 d'8.^\trill e'16_1^"D") fis'8.(^\trill g'16_1 a'8.^\trill b'16_1^"A") | % 42
  c''8.(^\trill b'16 a'8.^\trill_2 g'16) fis'8.(^\trill_2 e'16 d'8.^\trill_2 c'16) | % 43
  b4..(^\trill_2 a32 g) b4..(^\trill a32 g) | % 44
  c'4..(^\trill b32 a) c'4..(^\trill b32 a) | % 45
  d'4..(^\trill_3 c'32 b) d'4..(^\trill c'32 b) | % 46
  e'4..(^\trill_3 d'32 c') e'4..(^\trill d'32 c') | % 47
  fis'4..(^\trill^"D" e'32 d') fis'4..(^\trill e'32 d') | % 48
  g'4..(^\trill fis'32 e') g'4..(^\trill fis'32 e') | % 49
  a'4..(^\trill_3 g'32 fis') a'4..(^\trill g'32 fis') | % 50
  b'4..(^\trill_3 a'32 g') b'4..(^\trill a'32 g') | % 51
  c''2. c''8.(\trill_2^"A" b'16) | % 52
  a'8.(\trill_2 g'16 fis'8.\trill_2 e'16 d'4) c''8.(\trill_2^"A" b'16) | % 53
  a'8.(\trill_2 g'16 fis'8.\trill_2 e'16 d'4) a''8.(\trill_3 g''16) | % 54
  fis''8.(^\trill_3 e''16 d''8.^\trill_3 c''16 b'8.^\trill_3 a'16 g'8.^\trill_3 fis'16) | % 55
  e'8.(^\trill_3 d'16 c'8.^\trill_3 b16 a8.^\trill_3 g16 fis8.^\trill_3 e16) | % 56
  d16( fis a d' fis' a' d'' c'') b'( d''^1 g'' fis'' e'' d'' c''^2_\fing "(4)" b') | % 57
  a'16( g''^4 dis'' e'' b'^1_\fing "(3" c'' e'_\fing "1)" a') g'4( \grace { a'16 g' fis' g' } b'8.^3 a'16) | % 58
  g'4 fis'8.(^\trill_2 e'16 d'8.^\trill_2 c'16 b8.^\trill_2 a16) | % 59
  g8( b'^3) a'8.(^\trill g'16 fis'8.^\trill_2 e'16 d'8.^\trill_2 c'16) | % 60
  b8(^2 d''^3^"D") c''8.(^\trill_2 b'16 a'8.^\trill_2 g'16 fis'8.^\trill_2 e'16) | % 61
  d'8(^0 g''^4) fis''8.(^\trill e''16 d''8.^\trill_3 c''16 b'8.^\trill_3 a'16) | % 62
  g'8 g''16\tenuto d''\tenuto b'\tenuto g'\tenuto d'\tenuto^0_\fing "(2" b\tenuto^2_\fing "4)" g2 \bar "|." % 63
}
