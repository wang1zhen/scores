\version "2.24.4"

"viola-104" = \absolute {
  \clef alto \key g \major \time 4/4
  \tempo "Moderato"
  <g g'>4\f\tenuto <d' b'>\tenuto <g g'>\tenuto <g d'>\tenuto | % 1
  \voiceOne a'4^4 \oneVoice <d' c''> \voiceOne a' \oneVoice <a d'> | % 2
  <d' b'>4 <d' d''> <d' b'> <g g'> | % 3
  <d' e''>4( <d' d''>) <fis' a'>2 | % 4
  <d' b'>4 <d' d''> <d' b'> <g g'> | % 5
  <d' c''>4 <d' d''> <d' c''> \voiceOne a' | % 6
  \oneVoice <fis' a'>4 <g' a'> <fis' a'> <d' e''> | % 7
  <d' d''>4( <fis' a'>) <d' b'>2 | % 8
  <d' c''>4 <d' b'> <d' a'> <a d'> | % 9
  <d' e''>4 <d' d''> <d' b'> <g d'> | % 10
  <d' c''>4 <d' b'> <d' a'> <g g'> | % 11
  <g fis'>4( <g e'>) <g d'>2 | % 12
  <g g'>4 <d' b'> <g g'> <g d'> | % 13
  \voiceOne a'4^4 \oneVoice <d' c''> \voiceOne a' \oneVoice <a d'> | % 14
  <d' b'>4 <d' d''> <d' b'> <g g'> | % 15
  <d' e''>4\tenuto <fis' a'>\tenuto <g g'>2 \bar "|." % 16
}

"viola-104-lower" = \absolute {
  \key g \major \time 4/4
  \voiceTwo
  s1 | % 1
  a'4_0 s4 a'4 s4 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s2. a'4 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  a'4_0 s4 a'4 s4 | % 14
  s1 | % 15
  s1 \bar "|." % 16
}
