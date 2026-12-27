\version "2.24.4"

"violin-225" = \absolute {
  \clef treble \key e \major \time 4/4
  \tempo "Marziale"
  <e'' gis''>4\mf\downbow <b' gis''>8.( <cis'' gis''>16)\staccato <dis'' gis''>4 <e'' gis''>~ | % 1
  <e'' gis''>4 <fis' dis''> <cis'' a''>2 | % 2
  <dis'' fis''>4 <b' fis''>8.( <cis'' fis''>16)\staccato <dis'' fis''>4 <cis'' a''>~ | % 3
  <cis'' a''>4 <b' gis''> <e'' b''^4>2 | % 4
  <b' b''>4 \voiceOne e''8.( fis''16) \oneVoice <gis'_3 e''^4>4 <a'_4 dis''^3>~ | % 5
  <a' dis''>4 <dis'' cis'''^4> <a' dis''>2 | % 6
  <dis''_3 a''^2>4 \voiceOne fis'' \oneVoice <dis'' fis''> <b' a''>~ | % 7
  <b' a''>4 <e'' gis''> <e'' b''>2 | % 8
  <gis' e''>4 \voiceOne b'8.( cis''16) \oneVoice <gis' e''>4 <a' dis''>~ | % 9
  <a' dis''>4 <dis'' b''> <dis'' a''^2>2 | % 10
  <fis' dis''>4 <fis' a'>8.( <fis' dis''>16) <dis'' cis'''^4>4 <b' a''>~ | % 11
  <b' a''>4 <b' fisis''^2> <e'' gis''^2>2 | % 12
  <b' b''>4 <d'' e''>8.( <d'' e''>16)\staccato <d'' f''>4 <d'' e''>~ | % 13
  <d'' e''>4. <d'' gis''>8 c'''( b'') <c'' a''>4~ | % 14
  <c'' a''>4 <c'' e''>8 <a' c''> \voiceOne b'4^2 c''~^3 | % 15
  c''4 b'8(^1 a') r4\< e''~^4 | % 16
  e''8 e''4.^0 e''4 e''\fermata\ff | % 17
  \oneVoice <a' cis''>4\pp\downbow <e' cis''>8.( <fis' cis''>16)\staccato <gis' cis''>4 <a' cis''>~ | % 18
  <a' cis''>4 <d'_4 gis'> <gis' d''^2>2 | % 19
  <gis'_3 b'^1>4 gis'8(\staccato a')\staccato <gis' b'>4 <b' gis''>~ | % 20
  <b' gis''>4. <d'' fis''>8 <cis'' e''>( <gis' b'>) <e' cis''>4( | % 21
  <a' cis''>4) \voiceOne a''8( e'') \oneVoice <a' g''>4 <cis''_3 g''> | % 22
  \voiceOne fis''2 \oneVoice <d' a' f''> | % 23
  <cis'' e''>4(\tenuto <e' cis''>)\tenuto <dis' c''>(\tenuto <d' b'>)\tenuto | % 24
  <cis' a'>2~ <cis' a'>8 e' \tuplet 3/2 4 { dis'(\staccato^1 e'\staccato^1 fis')\staccato } | % 25
  \tuplet 3/2 4 { gis'8(\staccato a'\staccato b')\staccato cis''(\staccato_\markup \italic "rit." dis''\staccato e'')\staccato fis''\staccato gis''\staccato a''\staccato } fis''\staccato dis''\staccato | % 26
  <e'' gis''>4_\markup \italic "a tempo" <b' gis''>8.( <cis'' gis''>16)\staccato <dis'' gis''>4 <e'' gis''>~ | % 27
  <e'' gis''>4 <fis' dis''> <cis'' a''>2 | % 28
  <dis'' fis''>4 <b' fis''>8.( <cis'' fis''>16)\staccato <dis'' fis''>4 <cis'' a''>~ | % 29
  <cis'' a''>4 <b' gis''> <e'' b''>2 | % 30
  <b' b''>4 \voiceOne gis''8.( e''16) \oneVoice <gis'_4 d''>4 <d'' e''>~ | % 31
  <d'' e''>4 \voiceOne e''8( a'') \oneVoice <a' cis'''>2 | % 32
  <b' b''>4 <b' gis''> <dis''_4 a''> <fis' dis''^4> | % 33
  <gis' e''>2 e'''4\flageolet^4 r \bar "|." % 34
}

"violin-225-lower" = \absolute {
  \key e \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s4 b'4 s2 | % 5
  s1 | % 6
  s4 dis''8.( cis''16) s2 | % 7
  s1 | % 8
  s4 gis'4 s2 | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
  s2 dis'~_1 | % 15
  dis'4 fis'_2 gis'2~ | % 16
  gis'8 a'(_0 ais'_1 b')_1 c''(_2 cis'')_2 d''4_3 | % 17
  s1 | % 18
  s1 | % 19
  s1 | % 20
  s1 | % 21
  s4 cis'' s2 | % 22
  d''4( a') s2 | % 23
  s1 | % 24
  s1 | % 25
  s1 | % 26
  s1 | % 27
  s1 | % 28
  s1 | % 29
  s1 | % 30
  s4 b' s2 | % 31
  s4 cis''4 s2 | % 32
  s1 | % 33
  s1 \bar "|." % 34
}
