\version "2.24.4"

"viola-217" = \absolute {
  \clef alto \key ees \major \time 3/4
  \tempo "Lento"
  \voiceOne bes'8(\p c'' bes' c'' bes' ees'') | % 1
  bes'8( a' c'' bes' \oneVoice <bes g'> <g ees'>) | % 2
  \voiceOne d'8( f' d' f' d' f') | % 3
  d'2. | % 4
  f'8(^2 e'^2 f'^2 g'^3 aes'^4 g') | % 5
  bes'8( a' bes'^1 b'^1 d'' c'') | % 6
  bes'2. | % 7
  d''8([ c''] \oneVoice <g' bes'>[ <fis' a'> <c' aes'> <d'_0 bes'^1>)] | % 8
  \voiceOne g'8( aes' g') c''( aes'^4 g') | % 9
  f'8( g' f') bes'( g' f') | % 10
  ees'8( f' ees') aes'(^4 f' ees') | % 11
  d'8( ees' d' g' ees' d') | % 12
  d'8( ees' d' ees' g' ees') | % 13
  d'8(^4 c' d' c' b^3 c')^3 | % 14
  g'8( f' g' f'^2 e'^2 f'^2) | % 15
  d''8( c'' d'' c''^2 b'^2 c''^2) | % 16
  bes'!8( ees'' bes' b' d'' c'') | % 17
  \oneVoice <g' bes'!>8( <aes' c''> <g' bes'>) <fis' a'>\tenuto <bes aes'>\tenuto <bes d' bes'>\arpeggio\tenuto\upbow | % 18
  \voiceOne ees'2. | % 19
  bes'8( a' c'' bes' \oneVoice <bes g'> <g ees'>) | % 20
  \voiceOne d'2. | % 21
  d'8( f' d' f' g' aes') | % 22
  aes'8( f' d' f' g' aes') | % 23
  d''8( c'' bes' b' c'' \oneVoice <c' aes'>) | % 24
  \voiceOne g'4. g' | % 25
  g'8( aes' g' aes' g' ees') | % 26
  bes'8( c'' bes' ees'' d'' c'') | % 27
  aes'8( g' aes' f' g' aes') | % 28
  d''8 ees'' d'' c'' aes'4 | % 29
  g'8( aes' g') ees''(^4 f''^4 ees'')^4 | % 30
  f'8( g' f') d''( ees'' d'') | % 31
  ees'8( f' ees') c''( d'' c'') | % 32
  d'8( aes' g' f'^1 ees'^1 d') | % 33
  d'8( c' d' c'^3 b^3 c')^3 | % 34
  g'8( f' g' f'^2 e'^2 f')^2 | % 35
  d''8( c'' d'' c''^2 b'^2 c'')^2 | % 36
  bes'!8( ees'' bes' b') d''( c'') | % 37
  \oneVoice <g' bes'!>8( <aes' c''> <g' bes'>) <fis' a'>( <bes aes'> <bes d'>) | % 38
  <ees g ees'>2 r4 \bar "|." % 39
}

"viola-217-lower" = \absolute {
  \key ees \major \time 3/4
  \voiceTwo
  g'2. | % 1
  g'2 s4 | % 2
  aes2. | % 3
  aes8( bes aes bes aes bes) | % 4
  aes2. | % 5
  d'2. | % 6
  d'8( f'_2 e'_2 f'_2 g' aes') | % 7
  aes'4 s2 | % 8
  bes4. s4. | % 9
  d'4. s4. | % 10
  c'4. s4. | % 11
  b2. | % 12
  g2. | % 13
  ees2. | % 14
  aes2. | % 15
  ees'2. | % 16
  g'2 aes'4 | % 17
  s2. | % 18
  g8( bes g bes g bes) | % 19
  g'2 s4 | % 20
  aes8( bes aes bes aes bes) | % 21
  aes2. | % 22
  bes2. | % 23
  aes'4. aes'4 s8 | % 24
  bes8(\tenuto ees'_4\tenuto d'_4)\tenuto c'(\tenuto bes\tenuto g)\tenuto | % 25
  bes2. | % 26
  ees'2. | % 27
  bes2. | % 28
  f'2( c'8 c')\tenuto | % 29
  bes4. g' | % 30
  d'4. f' | % 31
  c'4. ees' | % 32
  b2. | % 33
  ees2. | % 34
  aes2. | % 35
  ees'2. | % 36
  g'2 aes'4 | % 37
  s2. | % 38
  s2. \bar "|." % 39
}
