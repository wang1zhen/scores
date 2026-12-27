\version "2.24.4"

"viola-103" = \absolute {
  \clef alto \key bes \major \time 3/4
  \tempo "Adagio"
  <bes d'>2(\p\downbow <g ees'>4) | % 1
  <bes d'>2( <g g'>4) | % 2
  <d' bes'>2( <d' a'>4) | % 3
  <g g'>2( <g d'>4) | % 4
  <g ees'>2( <g g'>4) | % 5
  <g d'>2( <d' bes'>4) | % 6
  <d' a'>2(\< <d' d''>4) | % 7
  <d' d''>2.\f | % 8
  <g d'>2(\p\downbow <g ees'>4) | % 9
  <bes d'>2( <g g'>4) | % 10
  <d' bes'>2( <d' a'>4) | % 11
  <g g'>2( <g d'>4) | % 12
  <g g'>2( <d' a'>4) | % 13
  <d' bes'>2( <d' d''>4) | % 14
  \voiceOne d''4( c'') \oneVoice <d' a'> | % 15
  <g g'>2.\fermata \bar "|." % 16
}

"viola-103-lower" = \absolute {
  \key bes \major \time 3/4
  \voiceTwo
  s2. | % 1
  s2. | % 2
  s2. | % 3
  s2. | % 4
  s2. | % 5
  s2. | % 6
  s2. | % 7
  s2. | % 8
  s2. | % 9
  s2. | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  d'2 s4 | % 15
  s2. \bar "|." % 16
}
