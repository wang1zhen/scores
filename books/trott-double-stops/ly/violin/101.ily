\version "2.24.4"

"violin-101" = \absolute {
  \clef treble \key g \major \time 4/4
  \tempo "Andante con moto"
  <g d'>2\downbow\mf <g e'> | % 1
  <b d'>2. <d' b'>4 | % 2
  <d' a'>4( <g g'>) \voiceOne fis'( e') | % 3
  \oneVoice <g d'>2. <d' b'>4 | % 4
  <d' c''>2 <fis'_3 a'^0> | % 5
  <d' b'>2 <g g'> | % 6
  \voiceOne a'2^0 a' | % 7
  \oneVoice <d' a'>2\< <d' d''>\f | % 8
  <g d'>2\p <g e'> | % 9
  <b d'>2. <d' b'>4 | % 10
  <d' a'>4( <g g'>) \voiceOne fis'( e') | % 11
  \oneVoice <g d'>2. <d' b'>4 | % 12
  \voiceOne c''4(\f e'') a'( c'') | % 13
  b'4( d'') e''( b') | % 14
  c''4(\> a') a'2 | % 15
  \oneVoice <g g'>1\fermata\p \bar "|." % 16
}

"violin-101-lower" = \absolute {
  \key g \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s2 g2 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  a'4_4( g') fis'( e') | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s2 g2 | % 11
  s1 | % 12
  d'2 d' | % 13
  d'2 d' | % 14
  d'2 e'4( fis') | % 15
  s1 \bar "|." % 16
}
