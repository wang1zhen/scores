\version "2.24.4"

"violin-108" = \absolute {
  \clef treble \key a \major \time 3/4
  \tempo "Moderato"
  <cis'' e''>4\staccato <cis'' e''>\staccato <b' e''>\staccato | % 1
  <a' e''>4\staccato <e' a'>2\accent\tenuto | % 2
  \voiceOne a'4\staccato^4 a'\staccato \oneVoice <fis' a'>\staccato | % 3
  <e' a'>2.\accent | % 4
  <d'' e''>4\staccato <d'' e''>\staccato <b' e''>\staccato | % 5
  <cis'' e''>4\staccato \voiceOne e''2\accent^4 | % 6
  \oneVoice <d' b'>4 <a' fis''>\staccato <a' fis''>\staccato | % 7
  <a' e''>2.\accent | % 8
  <cis'' e''>4\staccato <cis'' e''>\staccato <b' e''>\staccato | % 9
  <a' e''>4\staccato <e' a'>2\accent\tenuto | % 10
  \voiceOne a'4\staccato a'\staccato \oneVoice <fis' a'>\staccato | % 11
  <e' a'>2.\accent | % 12
  <a' fis''>4\staccato <a' gis''>\staccato <a' a''>\staccato | % 13
  <a' e''>4\staccato <cis'' e''>2\accent | % 14
  <d'' e''>4\staccato <b' e''>\staccato \voiceOne e''\staccato | % 15
  \oneVoice <a' e''>2\accent r4 \bar "|." % 16
}

"violin-108-lower" = \absolute {
  \key a \major \time 3/4
  \voiceTwo
  s2. | % 1
  s2. | % 2
  a'4_0 a' s4 | % 3
  s2. | % 4
  s2. | % 5
  s4 e''2_0 | % 6
  s2. | % 7
  s2. | % 8
  s2. | % 9
  s2. | % 10
  a'4 a' s4 | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  s2 e''4 | % 15
  s2. \bar "|." % 16
}
