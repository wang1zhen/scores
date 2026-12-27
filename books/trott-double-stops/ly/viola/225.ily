\version "2.24.4"

"viola-225" = \absolute {
  \clef alto \key a \major \time 4/4
  \tempo "Marziale"
  <a' cis''>4\mf\downbow <e' cis''>8.( <fis' cis''>16)\staccato <gis' cis''>4 <a' cis''>~ | % 1
  <a' cis''>4 <b gis'> <fis' d''>2 | % 2
  <gis' b'>4 <e' b'>8.( <fis' b'>16)\staccato <gis' b'>4 <fis' d''>~ | % 3
  <fis' d''>4 <e' cis''> <a' e''^4>2 | % 4
  <e' e''>4 \voiceOne a'8.( b'16) \oneVoice <cis'_3 a'^4>4 <d'_4 gis'^3>~ | % 5
  <d' gis'>4 <gis' fis''^4> <d' gis'>2 | % 6
  <gis'_3 d''^2>4 \voiceOne b' \oneVoice <gis' b'> <e' d''>~ | % 7
  <e' d''>4 <a' cis''> <a' e''>2 | % 8
  <cis' a'>4 \voiceOne e'8.( fis'16) \oneVoice <cis' a'>4 <d' gis'>~ | % 9
  <d' gis'>4 <gis' e''> <gis' d''^2>2 | % 10
  <b gis'>4 <b d'>8.( <b gis'>16) <gis' fis''^4>4 <e' d''>~ | % 11
  <e' d''>4 <e' bis'^2> <a' cis''^2>2 | % 12
  <e' e''>4 <g' a'>8.( <g' a'>16)\staccato <g' bes'>4 <g' a'>~ | % 13
  <g' a'>4. <g' cis''>8 f''( e'') <f' d''>4~ | % 14
  <f' d''>4 <f' a'>8 <d' f'> \voiceOne e'4^2 f'~^3 | % 15
  f'4 e'8(^1 d') r4\< a'~^4 | % 16
  a'8 a'4.^0 a'4 a'\fermata\ff | % 17
  \oneVoice <d' fis'>4\pp\downbow <a fis'>8.( <b fis'>16)\staccato <cis' fis'>4 <d' fis'>~ | % 18
  <d' fis'>4 <g_4 cis'> <cis' g'^2>2 | % 19
  <cis'_3 e'^1>4 cis'8(\staccato d')\staccato <cis' e'>4 <e' cis''>~ | % 20
  <e' cis''>4. <g' b'>8 <fis' a'>( <cis' e'>) <a fis'>4( | % 21
  <d' fis'>4) \voiceOne d''8( a') \oneVoice <d' c''>4 <fis'_3 c''> | % 22
  \voiceOne b'2 \oneVoice <g d' bes'> | % 23
  <fis' a'>4(\tenuto <a fis'>)\tenuto <gis f'>(\tenuto <g e'>)\tenuto | % 24
  <fis d'>2~ <fis d'>8 a \tuplet 3/2 4 { gis(\staccato^1 a\staccato^1 b)\staccato } | % 25
  \tuplet 3/2 4 { cis'8(\staccato d'\staccato e')\staccato fis'(\staccato_\markup \italic "rit." gis'\staccato a')\staccato b'\staccato cis''\staccato d''\staccato } b'\staccato gis'\staccato | % 26
  <a' cis''>4_\markup \italic "a tempo" <e' cis''>8.( <fis' cis''>16)\staccato <gis' cis''>4 <a' cis''>~ | % 27
  <a' cis''>4 <b gis'> <fis' d''>2 | % 28
  <gis' b'>4 <e' b'>8.( <fis' b'>16)\staccato <gis' b'>4 <fis' d''>~ | % 29
  <fis' d''>4 <e' cis''> <a' e''>2 | % 30
  <e' e''>4 \voiceOne cis''8.( a'16) \oneVoice <cis'_4 g'>4 <g' a'>~ | % 31
  <g' a'>4 \voiceOne a'8( d'') \oneVoice <d' fis''>2 | % 32
  <e' e''>4 <e' cis''> <gis'_4 d''> <b gis'^4> | % 33
  <cis' a'>2 a''4\flageolet^4 r \bar "|." % 34
}

"viola-225-lower" = \absolute {
  \key a \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s4 e'4 s2 | % 5
  s1 | % 6
  s4 gis'8.( fis'16) s2 | % 7
  s1 | % 8
  s4 cis'4 s2 | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
  s2 gis~_1 | % 15
  gis4 b_2 cis'2~ | % 16
  cis'8 d'(_0 dis'_1 e')_1 f'(_2 fis')_2 g'4_3 | % 17
  s1 | % 18
  s1 | % 19
  s1 | % 20
  s1 | % 21
  s4 fis' s2 | % 22
  g'4( d') s2 | % 23
  s1 | % 24
  s1 | % 25
  s1 | % 26
  s1 | % 27
  s1 | % 28
  s1 | % 29
  s1 | % 30
  s4 e' s2 | % 31
  s4 fis'4 s2 | % 32
  s1 | % 33
  s1 \bar "|." % 34
}
