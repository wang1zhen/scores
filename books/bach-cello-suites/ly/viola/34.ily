\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 18 页

"viola-34" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 3/4
  \voiceOne
  \oneVoice <c g e' c''>4\f\downbow^"(V)" \voiceOne c''8.\upbow a'16\downbow \oneVoice b'4\upbow | % 1
  <c g e' bes'>4\downbow \voiceOne bes'8.\upbow g'16\downbow \oneVoice a'4^4\upbow | % 2
  <b d'>8\mf\downbow e'16\upbow( f') \stemUp <c g f'>8.^( d'16) e'8\tenuto\upbow f'\tenuto\downbow \stemNeutral | % 3
  c'16( b c') a\downbow b8^1 d' g^0( f^3_\fing "(2)") | % 4
  <e_2 c' g'^3>4 <a_1 g'^3>8. e'16\tenuto_\markup \italic "cresc."( fis'\tenuto) d'( fis'^2 a'^0) | % 5
  <d a fis' c''>4\f \voiceOne c''8. a'16\upbow c''\downbow_"(V)"( b' a' g') | % 6
  \oneVoice <cis' g' a'^0>8_\markup \italic "dim."( bes'16 c''!) \voiceOne bes'8^1( a'16 c'') \oneVoice ees''8 fis' | % 7
  g'4 <g g'>2 \bar ":|.|:" % 8
  \voiceOne d'8 f'!16( e') f'8.( e'16\tenuto) d'\upbow( c' b! a) | % 9
  d'8^0 f'16\upbow_3( e'_2) f'8.( e'16\tenuto) d'_0( c'_3 d' b) | % 10
  \oneVoice c'16^1( e' gis' b') a'8.( b'32 c'') d'8^2 b' | % 11
  a'8( fis'^1) a'16\>( gis' fis' e'^3) d'8\trill( cis'16 d') | % 12
  cis'8\upbow\! a'\p\downbow e''( g''!16 f''!) g''8\downbow e''\upbow | % 13
  cis''8^4_3( bes'4^3_1) a'16\tenuto g'\tenuto f'^2( e' g'^3) cis'^4\upbow | % 14
  d'8^0_2 f'' g' e'' a'16^0( b'! d'' cis'') | % 15
  d''4 <d a f' d''>2 | % 16
  <c a fis'>8.\downbow^( g'32 a') g'16( fis' e'_\markup \italic "cresc.") fis'\tenuto( g'\tenuto) e'( fis' a') | % 17
  <a fis' c''>8.\f( d''32 e'') d''16( c'' b') c''\tenuto( d''\tenuto) b'( c'' e'') | % 18
  d''8[ b_\accent( c') a'^4] \voiceOne b'^1[( c''^2)] | % 19
  c''8[( b') a' b'] \oneVoice g'[( a)]\p\upbow | % 20
  bes8\tenuto( e'16\=1( f'\=1)) \voiceOne g'( f' e' g') \oneVoice f'8 b!^3\mp | % 21
  c'8^3\tenuto( fis'16\=1( g'\=1)) \voiceOne a'( g' fis' a') g'_\tenuto^3 d''^3_\fing "(o"_\markup \italic "dim."_( g'_\fing "3)" f'!^2) | % 22
  \oneVoice e'8 c'^3 f^3_2 d' g_\tenuto^0_3( c'16\=1( b\=1)) | % 23
  c'4 <c g e' c''>2\downbow \bar ":|." % 24
}

"viola-34-lower" = \absolute {
  \key c \major \numericTimeSignature \time 3/4
  \voiceTwo
  s4 d'8 s s4 | % 1
  s4 f'8_2 s s4 | % 2
  s2. | % 3
  s2. | % 4
  s2. | % 5
  s4 <g d'>8 s s4 | % 6
  s4 d'8 s s4 | % 7
  s2. | % 8
  \chordLeft <g b'!>8\mf^\downbow s \chordLeft <g b'!>^\downbow s s4 | % 9
  \chordLeft <gis_1 b'^2>8^\downbow s \chordLeft <gis b'>^\downbow s s4 | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  s2. | % 15
  s2. | % 16
  s2. | % 17
  s2. | % 18
  s2 d'4 | % 19
  <g d'>8\> s s4 s4\! | % 20
  s4 a4 s4 | % 21
  s4 b4 s4 | % 22
  s2. | % 23
  s2. \bar ":|." % 24
}
