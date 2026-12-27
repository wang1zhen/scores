\version "2.24.4"

"violin-107" = \absolute {
  \clef treble \key a \major \time 4/4
  \tempo "Marziale"
  <a' e''>2\f\tenuto <a' a''>\tenuto | % 1
  <a' fis''>2\tenuto <a' a''>\tenuto | % 2
  \voiceOne e''2 e'' | % 3
  \oneVoice <cis'' e''>2 \voiceOne e''^4 | % 4
  \oneVoice <cis'' e''>2\tenuto <a' a''>\tenuto | % 5
  <a' fis''>2\tenuto <a' a''>\tenuto | % 6
  \voiceOne gis''4.( fis''8) e''2 | % 7
  \oneVoice <cis'' e''>2 <a' e''> | % 8
  <cis'' e''>2\tenuto <a' a''>\tenuto | % 9
  <a' fis''>2\tenuto <a' a''>\tenuto | % 10
  \voiceOne e''2 e'' | % 11
  \oneVoice <cis'' e''>2 <a' e''> | % 12
  <cis'' e''>2\tenuto <a' a''>\tenuto | % 13
  <a' fis''>2\tenuto <a' a''>\tenuto | % 14
  \voiceOne gis''4.( fis''8) d''4( b') | % 15
  a'2.^4 \oneVoice r4 \bar "|." % 16
}

"violin-107-lower" = \absolute {
  \key a \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  b'4.( cis''8) d''4( b') | % 3
  s2 e''2_0 | % 4
  s1 | % 5
  s1 | % 6
  a'2 a'4( b') | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  b'4.( d''8) cis''4( b') | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
  a'2 d' | % 15
  a'2._0 s4 \bar "|." % 16
}
