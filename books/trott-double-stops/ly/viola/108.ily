\version "2.24.4"

"viola-108" = \absolute {
  \clef alto \key d \major \time 3/4
  \tempo "Moderato"
  <fis' a'>4\staccato <fis' a'>\staccato <e' a'>\staccato | % 1
  <d' a'>4\staccato <a d'>2\accent\tenuto | % 2
  \voiceOne d'4\staccato^4 d'\staccato \oneVoice <b d'>\staccato | % 3
  <a d'>2.\accent | % 4
  <g' a'>4\staccato <g' a'>\staccato <e' a'>\staccato | % 5
  <fis' a'>4\staccato \voiceOne a'2\accent^4 | % 6
  \oneVoice <g e'>4 <d' b'>\staccato <d' b'>\staccato | % 7
  <d' a'>2.\accent | % 8
  <fis' a'>4\staccato <fis' a'>\staccato <e' a'>\staccato | % 9
  <d' a'>4\staccato <a d'>2\accent\tenuto | % 10
  \voiceOne d'4\staccato d'\staccato \oneVoice <b d'>\staccato | % 11
  <a d'>2.\accent | % 12
  <d' b'>4\staccato <d' cis''>\staccato <d' d''>\staccato | % 13
  <d' a'>4\staccato <fis' a'>2\accent | % 14
  <g' a'>4\staccato <e' a'>\staccato \voiceOne a'\staccato | % 15
  \oneVoice <d' a'>2\accent r4 \bar "|." % 16
}

"viola-108-lower" = \absolute {
  \key d \major \time 3/4
  \voiceTwo
  s2. | % 1
  s2. | % 2
  d'4_0 d' s4 | % 3
  s2. | % 4
  s2. | % 5
  s4 a'2_0 | % 6
  s2. | % 7
  s2. | % 8
  s2. | % 9
  s2. | % 10
  d'4 d' s4 | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  s2 a'4 | % 15
  s2. \bar "|." % 16
}
