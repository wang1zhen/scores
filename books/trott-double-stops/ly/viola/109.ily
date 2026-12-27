\version "2.24.4"

"viola-109" = \absolute {
  \clef alto \key c \major \time 4/4
  \tempo "Moderato con moto"
  <c c'>2\accent\f <g g'>\accent | % 1
  <e' c''>2.\accent \holdAbove "3" <g g'>4\startTextSpan | % 2
  <a a'>4 <g g'>\stopTextSpan <a a'> <d' b'> | % 3
  <e' c''>2. <e c'>4\p | % 4
  <d b>2 <g g'>4(\staccato <g g'>)\staccato | % 5
  <e c'>2 <g g'>4(\staccato <g g'>)\staccato | % 6
  <d b>2 <g g'>4(\staccato <g g'>)\staccato | % 7
  <g'\harmonic^3>2^"harm." <c'\harmonic_3> | % 8
  <c c'>2\accent\f <g g'>\accent | % 9
  <e' c''>2.\accent <g g'>4 | % 10
  <a a'>4 <g g'> <a a'> <b_3 f'^2> | % 11
  <c' e'>2. <c' e'>4\p | % 12
  <b d'>2 <g g'>4(\staccato <g g'>)\staccato | % 13
  <c' e'>2 <g g'>4(\staccato <g g'>)\staccato | % 14
  <b d'>2 <g g'>4(\staccato <g g'>)\staccato | % 15
  \voiceOne g'4( f') e'( d') | % 16
  \oneVoice <e c'>2\accent\f <g g'>\accent | % 17
  <e' c''>2.\accent <g g'>4 | % 18
  <a a'>4 <g g'> <a a'> <d' b'> | % 19
  <e' c''>2. <e c'>4\p | % 20
  <d b>2 <g g'>4(\staccato <g g'>)\staccato | % 21
  <e c'>2 <g g'>4(\staccato <g g'>)\staccato | % 22
  <d b>2 <g g'>4(\staccato <g g'>)\staccato | % 23
  <g'\harmonic^3>2^"harm." <c'\harmonic_3> | % 24
  <c c'>2\accent\f <g g'>\accent | % 25
  <e' c''>2.\accent <g' e''>4 | % 26
  <e' c''>4 <g g'> <g e'> <c c'> | % 27
  <a a'>2. <d' b'>4\ff | % 28
  <e' c''>4 <f' d''> <g' e''> <e' c''> | % 29
  <f' d''>4 <e' c''> <d' b'> <c' a'> | % 30
  <b g'>4 <a f'> <g e'> <d b> | % 31
  <e c'>2 <e' c''>4\staccato r \bar "|." % 32
}

"viola-109-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
  s1 | % 15
  g2 g | % 16
  s1 | % 17
  s1 | % 18
  s1 | % 19
  s1 | % 20
  s1 | % 21
  s1 | % 22
  s1 | % 23
  s1 | % 24
  s1 | % 25
  s1 | % 26
  s1 | % 27
  s1 | % 28
  s1 | % 29
  s1 | % 30
  s1 | % 31
  s1 \bar "|." % 32
}
