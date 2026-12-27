\version "2.24.4"

"viola-121" = \absolute {
  \clef alto \key ees \major \time 3/4
  \tempo "Lento"
  \voiceOne bes'2.\p | % 1
  \oneVoice <g' bes'>4\tenuto <ees' bes'>\tenuto <bes ees'>\tenuto | % 2
  \voiceOne bes'2. | % 3
  \oneVoice <aes' bes'>4\tenuto <f' bes'>\tenuto <bes f'>\tenuto | % 4
  \voiceOne c''2. | % 5
  bes'2. | % 6
  bes'2. | % 7
  bes'8( c'' bes' ees'' c'' a') | % 8
  bes'2. | % 9
  \oneVoice <g' bes'>4\tenuto <ees' bes'>\tenuto <bes ees'>\tenuto | % 10
  \voiceOne bes'2. | % 11
  \oneVoice <aes' bes'>4\tenuto <f' bes'>\tenuto <bes f'>\tenuto | % 12
  \voiceOne f'8( g' f' d' ees' f') | % 13
  \oneVoice <d'_4 aes'^3>4\tenuto <d' f'>\tenuto <d' bes'>\tenuto | % 14
  \voiceOne g'8( aes' g' d' ees' f') | % 15
  \oneVoice <bes g'>4\tenuto <g ees'>\tenuto <g bes>\tenuto | % 16
  \voiceOne g'2. | % 17
  \oneVoice <bes g'>4\tenuto <g' ees''>\tenuto <bes g'>\tenuto | % 18
  \voiceOne aes'8( g' f' e' f' g') | % 19
  \oneVoice <c' aes'>4\tenuto <aes' c''>\tenuto <c' aes'>\tenuto | % 20
  \voiceOne bes'2. | % 21
  bes'2. | % 22
  bes'8( c'' bes' ees'' a' c'') | % 23
  bes'2. | % 24
  ees'2. | % 25
  \oneVoice <bes ees'>4\tenuto <g' ees''>\tenuto <g ees'>\tenuto | % 26
  \voiceOne f'8( g' f'^2 e'^2 f'^2 g') | % 27
  \oneVoice <c' aes'>4\tenuto <aes f'>\tenuto <ees' c''>\tenuto | % 28
  \voiceOne bes'2. | % 29
  bes'2. | % 30
  ees'2. | % 31
  \oneVoice <ees g ees'>2. \bar "|." % 32
}

"viola-121-lower" = \absolute {
  \key ees \major \time 3/4
  \voiceTwo
  g'8( f' ees' d' ees' f') | % 1
  s2. | % 2
  aes'8( g' f'_2 e'_2 f'_2 g') | % 3
  s2. | % 4
  aes'8( g' f' aes' g' f') | % 5
  g'8( f' ees' g' f' ees') | % 6
  aes'8( d' ees' e'_2 f'_2 fis')_2 | % 7
  g'2. | % 8
  g'8( f' ees' d' ees' f') | % 9
  s2. | % 10
  aes'8( g' f'_2 e'_2 f'_2 g') | % 11
  s2. | % 12
  d'2. | % 13
  s2. | % 14
  bes2. | % 15
  s2. | % 16
  bes8( c' bes a bes g) | % 17
  s2. | % 18
  c'2. | % 19
  s2. | % 20
  aes'8( g' f'_2 e'_2 f'_2 g') | % 21
  aes'8( f' d' f' e'_2 f')_2 | % 22
  g'2. | % 23
  g'8( f' ees' g' f' ees') | % 24
  bes8( c' bes g aes a)_2 | % 25
  s2. | % 26
  aes2. | % 27
  s2. | % 28
  aes'8( f' d' aes' d' ees') | % 29
  e'8(_2 f'_2 g' f' aes' d') | % 30
  g8( bes_2 a_2 bes_2 c' bes) | % 31
  s2. \bar "|." % 32
}
