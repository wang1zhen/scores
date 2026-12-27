\version "2.24.4"

"violin-103" = \absolute {
  \clef treble \key f \major \time 3/4
  \tempo "Adagio"
  <f' a'>2(\p\downbow <d' bes'>4) | % 1
  <f' a'>2( <d' d''>4) | % 2
  <a' f''>2( <a' e''>4) | % 3
  <d' d''>2( <d' a'>4) | % 4
  <d' bes'>2( <d' d''>4) | % 5
  <d' a'>2( <a' f''>4) | % 6
  <a' e''>2(\< <a' a''>4) | % 7
  <a' a''>2.\f | % 8
  <d' a'>2(\p\downbow <d' bes'>4) | % 9
  <f' a'>2( <d' d''>4) | % 10
  <a' f''>2( <a' e''>4) | % 11
  <d' d''>2( <d' a'>4) | % 12
  <d' d''>2( <a' e''>4) | % 13
  <a' f''>2( <a' a''>4) | % 14
  \voiceOne a''4( g'') \oneVoice <a' e''> | % 15
  <d' d''>2.\fermata \bar "|." % 16
}

"violin-103-lower" = \absolute {
  \key f \major \time 3/4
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
  a'2 s4 | % 15
  s2. \bar "|." % 16
}
