\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 47-48 页。

"viola-26" = \absolute {
  \clef alto \key aes \major \numericTimeSignature \time 4/4
  \tempo "Moderato"
  aes16\tenuto ees\tenuto f\tenuto g\tenuto aes( bes c') des'\tenuto ees'\tenuto aes\tenuto bes\tenuto c'\tenuto des'( ees' f') g'\tenuto | % 1
  aes'16^\markup \italic "simile" c' des' ees' f'( g' aes') bes' c'' ees' f' g' aes'( bes' c'') des'' | % 2
  ees''16 aes'^1 bes' c'' des''( ees'' f'') g'' \clef treble aes'' c'' des'' ees'' f''( g''^1 aes'') bes'' | % 3
  c'''16( bes'' aes'') g'' \clef alto f''^\markup \italic "restez" ees'' des'' c'' f''( ees'' des'') c'' bes' aes' g' f' | % 4
  ees'16 ees_2 f g_0 aes( bes c') d'_0 ees' g aes bes c'( d' ees') f' | % 5
  g'16 bes c' d' ees'( f' g') aes' bes' ees' f' g' aes'( bes' c'') d'' | % 6
  ees''16 g' aes' bes' c''( d''^1 ees'') f'' g'' bes' c'' d'' ees''( f''^1 g'') aes'' | % 7
  \clef treble bes''16 d'' ees'' f'' g''( aes''^1 bes'') c''' des'''!^\markup \italic "restez" c''' bes'' aes'' g'' f'' ees'' des'' | % 8
  \clef alto c''16 aes^1^"G" bes c' des'( ees' f') g' aes' bes' c'' des'' ees'' aes bes c' | % 9
  des'16 des ees f ges( aes bes) c' des' ees' f' ges' aes' bes' c'' des'' | % 10
  bes'16 bes c' d'^0 ees'( f' g'!) a'^0 bes' c'' d''^1 ees'' f'' bes^1 c' d' | % 11
  ees'16 ees f g aes( bes c') d'_0 ees'^1 f' g' aes' bes' c'' d'' ees'' | % 12
  c''16 c' d' e' f'( g' a') bes' c'' d''^1 e'' f'' g'' c' d' e' | % 13
  f'16 f(_1^\fing "(2" g)_2^\fing "3)" aes! bes_1 c' des'! bes g_0 g( aes) bes c' des' ees'! c' | % 14
  aes16 aes( bes) c' des' ees' f' des' bes bes( c') des' ees' f' g' ees' | % 15
  c'16 c'( des') ees' f' g' aes' f' des' des'( ees') f' g' aes' bes' g' | % 16
  ees'16 ees'( f') g' aes' bes' c'' aes' f' f'( g') aes' bes' c'' des'' bes' | % 17
  g'16 g'( aes') bes' c'' des'' ees'' c'' aes' ees'( aes') c'' ees'' c'' aes' ees' | % 18
  f'16 des f aes des' f' aes' f' ees' ees'' c'' aes' g' ees' des' bes | % 19
  aes16 aes bes c' des'( ees' f') g' aes' aes'^1 c'' ees'' aes'' ees'' c'' aes' | % 20
  g'16 ees' f' g' aes'( bes' c'') des'' \clef treble ees'' f'' \hold "1" g''^1\startTextSpan aes'' bes'' c''' des'''^4 g''\stopTextSpan | % 21
  aes''16 \clef alto aes^1^"G" bes c' des'( ees' f') g' aes' aes'^1 c'' ees'' aes'' ees'' c'' aes' | % 22
  g'16 ees' f' g' aes'( bes' c'') des'' \clef treble ees'' f'' \hold "1" g''^1\startTextSpan aes'' bes'' c''' des''' g''^1\stopTextSpan | % 23
  aes''16 \clef alto aes^1^"G" bes c' des'( ees' f') g' aes' aes'^1 c'' ees'' aes'' ees'' c'' aes' | % 24
  des''16 des ees f ges( aes bes) c' des' des'^1 f' aes' des'' aes' f' des' | % 25
  bes16 bes_2^"G" c' d' ees'( f' g'!)^1 a' bes' bes'^1^"D" d'' f'' bes'' f'' d'' bes' | % 26
  ees''16 ees f g aes!( bes c') d' ees' ees' g' bes' ees'' bes' g' ees' | % 27
  des''!16( bes' g') ees' fes' des'( bes aes) g bes des' fes' ees' g' bes' c'' | % 28
  des''16( bes' g') ees' fes' des'( bes aes) g bes des' fes' ees' g' bes' c'' | % 29
  des''16( bes' g') ees' fes' des'( bes aes) ges bes des' ces' bes aes ges fes | % 30
  ees16 ges aes bes ces'( des' ees') fes' g' ces' des' ees' fes'( g' aes') bes' | % 31
  ces''16 ges' aes' bes' ces''( des''^1 ees'') fes'' ges'' ces''^1^"D" des'' ees'' \clef treble fes''( ges'' aes'') bes'' | % 32
  ces'''16 ces''' bes'' aes'' ges'' fes'' ees'' des'' \hold "1" ces''^1\startTextSpan ces'''! ces'' des'' ees''( des'' ees'') ces''\stopTextSpan | % 33
  \hiddenTime 2/4 \clef alto ges'16 ges'' ges' aes' bes'( aes' bes') ges' \bar "" % 34
  \continueBar \key a \major a'16^1 a'' a' b' cis''( b' cis'') a' | % 34 cont.
  e'16^1 e'' e' fis' gis'( fis' gis') e' \bar "" % 35
  \continueBar \key aes \major aes'16^1 aes'' aes' bes' ces''( bes' ces'') aes' | % 35 cont.
  \hiddenTime 4/4 ees'16^1 ees'' ees' f' g'( ees' f') g' aes' ees' ces'' aes' ees' ces' aes ces' | % 36
  ees16 ees'' ees' f' g'( ees' f') g' aes' ees' ces'' aes' ees' ces' aes ces' | % 37
  ees16 g bes ees' g'^1 bes' ees'' g''^1_1 \clef treble bes'' ees''' bes'' g'' \clef alto ees''(^2 bes')^3 g' bes' | % 38
  ees'1^1 | % 39
  aes16 aes bes c' des'( ees' f') g' aes' aes'^1 c'' ees'' aes'' ees'' c'' aes' | % 40
  des''16 des ees f ges( aes bes) c' des' des'^1 f' aes' des'' aes' f' des' | % 41
  bes16 bes_2^"G" c' d' ees'( f' g'!)^1 a' bes' bes'^1^"D" d'' f'' bes'' f'' d'' bes' | % 42
  ees''16 ees f g aes!( bes c') d'^0 ees' ees' g' bes' ees'' bes' g' ees' | % 43
  des''!16( bes') g' ees' des' bes g des c( ees) aes c' ees' aes' c'' ees'' | % 44
  des''16( bes') g' ees' des' bes g des c( ees) aes c' ees' aes' c'' ees'' | % 45
  des16 f aes des' f' aes' g' f' ees' ees'' c'' aes' g' ees' des' bes | % 46
  aes16 aes' aes bes c'( bes c') aes ees' ees'' ees' f' g'( f' g') ees' | % 47
  aes'16^1 aes'' aes' bes' c''( bes' c'') aes' ees'^1 ees'' ees' f' g'( f' g') ees' | % 48
  aes16 aes' aes bes c'( bes c') aes ees' ees'' ees' f' g'( f' g') ees' | % 49
  aes'16^1 aes'' aes' bes' c''( bes' c'') aes' ees'^1 ees'' ees' f' g'( f' g') ees' | % 50
  aes'16 c'' ees'' c'' aes' ees' c' ees'^4 aes aes c' ees' aes'^1 aes' c'' ees'' | % 51
  aes''16 aes'' ees'' c'' aes' aes' ees' c' aes c' ees' aes' \clef treble c''^1^"D" ees'' aes'' c''' | % 52
  \clef alto <c aes>1 \bar "|." % 53
}
