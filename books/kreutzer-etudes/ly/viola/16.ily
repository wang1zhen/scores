\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 27–28 页。

"viola-16-bowings" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 12/8
  \mark \markup \small \bold "1." g8 b d' g'( a'16 g') fis' g' g8 b d' g'( a'16 g') fis' g' \bar "||"
  \mark \markup \small \bold "2." g8 b d' g'16[( a'32 g' a' g' a' g')] fis'16[ g'] g8 b d' g'16[( a'32 g' a' g' a' g')] fis'16[ g'] \bar "||"
  \mark \markup \small \bold "3." g8 b d' a'32[( g' a' g' a' g' a' g')] fis'16[ g'] g8 b d' a'32[ g'( a' g' a' g' a' g')] fis'16[ g'] \bar "||"
}

"viola-16" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 12/8
  \tempo "Moderato"
  g8\tenuto\f b\tenuto d'\tenuto g'4^\trill\sf fis'16 g' g8\tenuto b\tenuto d'\tenuto g'4^\trill\sf fis'16 g' | % 1
  fis'8\tenuto g'\tenuto a'\tenuto g'\tenuto fis'\tenuto e'\tenuto d'\tenuto a\tenuto g\tenuto fis\tenuto g\tenuto a\tenuto | % 2
  d8_\markup \italic "simile" fis a c'4^\trill\sf b16 c' d8 fis a c'4^\trill\sf b16 c' | % 3
  b8 c' d' c' b a g b d' g'4^\trill fis'16 g' | % 4
  b'8 c'' d'' g'4^\trill fis'16 g' b'8 c'' d'' g'4^\trill fis'16 g' | % 5
  a'8 cis'' d'' fis'4^\trill e'16 fis' a'8 cis'' d'' fis'4^\trill e'16 fis' | % 6
  g'8 b' a' g'4^\trill fis'16 e' a'8^4 fis' d' cis'4^\trill b16 cis' | % 7
  d'8^4 a' fis' d'(_4 a) fis\staccato d2. | % 8
  g8 b d' g'4^\trill fis'16 g' g8 b d' f'4^\trill e'16 f' | % 9
  e'8 g' c'' c''4^\trill b'16 c'' c'8 d' e' d' c' b | % 10
  a8 cis'^1 e' a'4^\trill gis'16 a' a8^1 cis' e' g'4^\trill fis'16 g' | % 11
  fis'8 a' d'' d''4^\trill cis''16 d'' d'8 e' fis' g' a' b' | % 12
  c''!8 a' d'' d''4^\trill cis''16 d'' b'8 g' d'' d''4^\trill cis''16 d'' | % 13
  a'8 fis' d'' d''4^\trill cis''16 d'' b'8 g' d'' d''4^\trill cis''16 d'' | % 14
  c''!8 a' d'' d''4^\trill cis''16 d'' b'8 g' d'' d''4^\trill cis''16 d'' | % 15
  a'8 fis' d'' d''4^\trill cis''16 d'' a'8 fis' d'' d''4^\trill cis''16 d'' | % 16
  b'8 c''! d'' g'4^\trill fis'16 g' e'8 fis' g' c'4^\trill b16 c' | % 17
  c''8^1 d'' e'' a'4^\trill g'16 a' fis'8 g' a' d'4^\trill cis'16 d' | % 18
  d''8^1 e'' fis'' b'4^\trillNatural a'16 b' g'8 a' b' e'4^\trill dis'16 e' | % 19
  e''8 fis'' g'' c''4^\trill_2 b'16 c'' a'8 b' c'' b' a' g' | % 20
  fis'8 g'^1 a' d'4^\trill cis'16 d' g'8 a' b' d'4^\trill cis'16 d' | % 21
  a'8 b' c'' d'4^\trill cis'16 d' g'8 a' b' d'4^\trill cis'16 d' | % 22
  fis'8 g' a' d'4^\trill cis'16 d' g'8 a' b' d'4^\trill cis'16 d' | % 23
  a'8 b' c'' d'4^\trill cis'16 d' fis'8 g' a' d'4^\trill cis'16 d' | % 24
  g'8 a' bes' bes'4^\trill a'16 g' fis'8^1 g' a' a'4^\trillFlat g'16 fis' | % 25
  g'8^1 a' bes' bes'4^\trill a'16 g' fis'8^1 g' a' a'4^\trillFlat g'16 fis' | % 26
  g'8^1 a' bes' bes'4^\trill a'16^3 g' c''8^1 d'' ees'' ees''4^\trillNatural d''16 c'' | % 27
  f'8 g' a' a'4^\trillFlat g'16^3 f' bes'8^1 c'' d'' d''4^\trill c''16 bes' | % 28
  ees'8 f' g' g'4^\trill f'16 ees' a'!8 bes' c'' c''4^\trill bes'16 a' | % 29
  d'8 e'! fis'! fis'4^\trill e'16 d' bes'8 g' e' cis'4^\trill b!16 cis' | % 30
  d'8 e' fis' fis'4^\trill e'16 d' bes'8 g' e' cis'4^\trill b!16 cis' | % 31
  d'8 e' fis' fis'4^\trill e'16 d' d''8 d' e' fis'4^\trill e'16 d' | % 32
  fis''8^3 d'^0 e'^1 fis'4^\trill e'16 d' a''8\flageolet d'^0 e'^1 fis'4^\trill e'16 d' | % 33
  c'''8^4 a''^3 \hold "1" fis''^1\startTextSpan d''4^\trill cis''16 d'' c'''!8 a'' fis'' d''4^\trill cis''!16 d'' | % 34
  c'''!8 a'' fis'' d''4^\trill cis''16 d'' c'''!8 a'' fis'' d'' c''\stopTextSpan a'^0 | % 35
  g8^0 b d' g'4^\trill fis'16 g' g8 b d' g'4^\trill fis'16 g' | % 36
  c8 e g c'4^\trill b16 c' c8 e g c'4^\trill b16 c' | % 37
  a8 cis'^1 e' a'4^\trill gis'16 a' a8^3 cis'^1 e' a'4^\trill gis'16 a' | % 38
  d8_1 fis a d'4^\trill_2 cis'16 d' d8_1 fis a d'4^\trill_2 cis'16 d' | % 39
  fis'8 a' d'' d''4^\trill cis''16 d'' b'8 a' g' g'4^\trill fis'16 g' | % 40
  fis'8 a' d'' d''4^\trill cis''16 d'' b'8 a' g' g'4^\trill fis'16 g' | % 41
  fis'8 a' d'' d''4^\trill cis''16 d'' b'8 c'' d'' e'' c'' a' | % 42
  d''8 b' g' c'' a' fis' g' d' c' b a g | % 43
  fis8_1 a d' d'4^\trill cis'16 d' b8 a g g4^\trill fis16 g | % 44
  fis8 a d' d'4^\trill cis'16 d' b8 a g g4^\trill fis16 g | % 45
  fis8 a d' d'4^\trill cis'16 d' b8 c' d' e' c' a | % 46
  d'8 b_1 g_0 c'_3 a fis g b d' g'4^\trill fis'16 g' | % 47
  b8 d' g' b'4^\trill a'16 b' d'8 g' b' d''4^\trill cis''16 d'' | % 48
  g'8^1 b' d'' g''4^\trill_2 fis''16 g'' d'8^0 g'^3 b' d''4^\trill cis''16 d'' | % 49
  b8 d' \hold "1" g'^1\startTextSpan b'4^\trill a'16 b' g'8 d''^4 b'^3 g'(\stopTextSpan d')^0 b^2 | % 50
  g1. \bar "|." % 51
}
