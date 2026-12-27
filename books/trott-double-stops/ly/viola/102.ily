\version "2.24.4"

"viola-102" = \absolute {
  \clef alto \key c \major \time 3/4
  \tempo "Allegretto"
  <g g'>4\staccato\mf\downbow <g e'>\staccato <c c'>\staccato | % 1
  \voiceOne g8( a b c') d'( e') | % 2
  \oneVoice <g f'>4\staccato <g d'>\staccato <d' b'>\staccato | % 3
  \voiceOne d''8( b') g'( f' e' f') | % 4
  \oneVoice <g e'>4\staccato <g g'>\staccato <c c'>\staccato | % 5
  \voiceOne d'8( e' f' d') g'( f') | % 6
  \oneVoice <g e'>4\staccato <g f'>\staccato <g a'>\staccato | % 7
  \voiceOne g'8( a' g') e'( f' d') | % 8
  \oneVoice <g e'>4\staccato <g g'>(\tenuto <g g'>)\tenuto | % 9
  <g f'>4\staccato <g d'>(\tenuto <g d'>)\tenuto | % 10
  <g f'>4\staccato <d' d''>(\tenuto <d' d''>)\tenuto | % 11
  <d' b'>4\staccato <g g'>(\tenuto <g g'>)\tenuto | % 12
  <g e'>4\staccato <g g'>(\tenuto <g g'>)\tenuto | % 13
  <g f'>4\staccato <d' b'>(\tenuto <d' b'>)\tenuto | % 14
  \voiceOne d''8( b') g'( f' e' d') | % 15
  \oneVoice <c c'>2 c''4\stopped^"pizz. l.h." \bar "|." % 16
}

"viola-102-lower" = \absolute {
  \key c \major \time 3/4
  \voiceTwo
  s2. | % 1
  c2 g4 | % 2
  s2. | % 3
  d'4 g2 | % 4
  s2. | % 5
  g2 g4 | % 6
  s2. | % 7
  g4( g8)[ g(] g4) | % 8
  s2. | % 9
  s2. | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  d'4 g2 | % 15
  s2. \bar "|." % 16
}
