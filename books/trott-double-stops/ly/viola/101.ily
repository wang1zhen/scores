\version "2.24.4"

"viola-101" = \absolute {
  \clef alto \key c \major \time 4/4
  \tempo "Andante con moto"
  <c g>2\downbow\mf <c a> | % 1
  <e g>2. <g e'>4 | % 2
  <g d'>4( <c c'>) \voiceOne b( a) | % 3
  \oneVoice <c g>2. <g e'>4 | % 4
  <g f'>2 <b_3 d'^0> | % 5
  <g e'>2 <c c'> | % 6
  \voiceOne d'2^0 d' | % 7
  \oneVoice <g d'>2\< <g g'>\f | % 8
  <c g>2\p <c a> | % 9
  <e g>2. <g e'>4 | % 10
  <g d'>4( <c c'>) \voiceOne b( a) | % 11
  \oneVoice <c g>2. <g e'>4 | % 12
  \voiceOne f'4(\f a') d'( f') | % 13
  e'4( g') a'( e') | % 14
  f'4(\> d') d'2 | % 15
  \oneVoice <c c'>1\fermata\p \bar "|." % 16
}

"viola-101-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s2 c2 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  d'4_4( c') b( a) | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s2 c2 | % 11
  s1 | % 12
  g2 g | % 13
  g2 g | % 14
  g2 a4( b) | % 15
  s1 \bar "|." % 16
}
