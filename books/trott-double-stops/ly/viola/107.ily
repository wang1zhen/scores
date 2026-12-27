\version "2.24.4"

"viola-107" = \absolute {
  \clef alto \key d \major \time 4/4
  \tempo "Marziale"
  <d' a'>2\f\tenuto <d' d''>\tenuto | % 1
  <d' b'>2\tenuto <d' d''>\tenuto | % 2
  \voiceOne a'2 a' | % 3
  \oneVoice <fis' a'>2 \voiceOne a'^4 | % 4
  \oneVoice <fis' a'>2\tenuto <d' d''>\tenuto | % 5
  <d' b'>2\tenuto <d' d''>\tenuto | % 6
  \voiceOne cis''4.( b'8) a'2 | % 7
  \oneVoice <fis' a'>2 <d' a'> | % 8
  <fis' a'>2\tenuto <d' d''>\tenuto | % 9
  <d' b'>2\tenuto <d' d''>\tenuto | % 10
  \voiceOne a'2 a' | % 11
  \oneVoice <fis' a'>2 <d' a'> | % 12
  <fis' a'>2\tenuto <d' d''>\tenuto | % 13
  <d' b'>2\tenuto <d' d''>\tenuto | % 14
  \voiceOne cis''4.( b'8) g'4( e') | % 15
  d'2.^4 \oneVoice r4 \bar "|." % 16
}

"viola-107-lower" = \absolute {
  \key d \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  e'4.( fis'8) g'4( e') | % 3
  s2 a'2_0 | % 4
  s1 | % 5
  s1 | % 6
  d'2 d'4( e') | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  e'4.( g'8) fis'4( e') | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
  d'2 g | % 15
  d'2._0 s4 \bar "|." % 16
}
