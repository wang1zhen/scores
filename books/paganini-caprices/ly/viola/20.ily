\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 51–52 页

"viola-20" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 6/8
  \tempo "Allegretto"
  \voiceOne
  b'4.^3(\=1( c''8 a' b') | % 1
  g'4.( d'8 d''^4 c''^3)\=1) | % 2
  b'4.^3(\=1( c''8 a' b') | % 3
  g'4.( d'8 b'^1 c'')\=1) | % 4
  d''4.(\=1( e''8 d'' cis'') | % 5
  d''4.( b'8^2 d'' c''!)\=1) | % 6
  b'4(\=1( a'8~ a' b' a') | % 7
  a'4.^1( d''8 cis''^4 c''^3)\=1) | % 8
  b'4.^3(\=1( c''8 a' b') | % 9
  g'4.( d'8 d''^4 c'')\=1) | % 10
  b'4.^3(\=1( c''8 a' b') | % 11
  g'4.( d'8 b'^1 c'')\=1) | % 12
  d''4.(\=1( e''8 d'' cis'') | % 13
  d''4( b'8^2~ b'4 a'8)\=1) | % 14
  g'4.^1(\=1( fis'8 g' a') | % 15
  g'2.\=1) | % 16
  \clef treble <d''^2 b''^3>4. <b' g''^2>8( <c'' a''> <cis'' ais''>) | % 17
  <d'' b''^3>4. <b' g''^2>8( <c''! a''!> <cis'' ais''^3>) | % 18
  <d'' b''^3>4. <e'' c'''!^4>8( <d'' b''> <cis'' ais''^3>) | % 19
  <d'' b''^3>4. <b' g''^2> | % 20
  \clef alto <b^2 d''^3>4. <c'^2 e''^3>8( <b^2 d''^3> <ais^2 cis''^3>) | % 21
  <b^2 d''^3>4. <g^2 b'^3>8( <fis^2 a'^3> <e^2 g'^3>) | % 22
  <b g'>4. <c' fis'>8( <c' g'> <c' a'>) | % 23
  \oneVoice <g b g'>8\downbow <g b g'>\downbow <g b g'>\downbow <g b g'>4\downbow r8 \bar "||" % 24
  \bar ".|:" e16\f\trill( dis e) fis\staccato( g\staccato fis\staccato) e16\trill( dis e) fis\staccato( g\staccato fis\staccato) | % 25
  e16\trill( dis e) fis\staccato( g\staccato a\staccato) b16\trill( ais b) cis'\staccato( dis'\staccato b\staccato) | % 26
  e'16^2_"D"\trill( dis'^1 e'^2) fis'\staccato^3( g'\staccato^4 a'\staccato^4^0) \clef treble b'^\trillSharp( ais'^1 b'^1) g''\staccato^4_"A"( fis''\staccato^3 e''\staccato^2) | % 27
  dis''16^1\trill( fis''^3 b''^2) dis'''\staccato_1( fis'''\staccato_3 b'''\staccato_4) \clef alto <b_1 b'^4>8\staccato\tenuto\downbow <b b'>\staccato\tenuto\upbow( <b b'>\staccato\tenuto\upbow) | % 28
  e16\trill( dis e) fis\staccato( g\staccato fis\staccato) e16\trill( dis e) fis\staccato( g\staccato fis\staccato) | % 29
  e16\trill( dis e) fis\staccato( g\staccato a\staccato) b16\trill( ais b) cis'\staccato( dis'\staccato b\staccato) | % 30
  e'16^2_"D"\trill( dis'^1 e'^1) fis'\staccato( g'\staccato a'\staccato) \clef treble b'^\trillSharp^2_"D"( ais' b') a''!\staccato^4( fis''\staccato^3 dis''\staccato) | % 31
  e''16\trill( dis'' e'') g''\staccato^1 b''\staccato^3 e'''\staccato^4 <e' e''>8_\staccato_\tenuto <e' e''>_\staccato_\tenuto_( <e' e''>_\staccato_\tenuto) \bar ":|.|:" % 32
  \clef alto d''!16^2\trill\downbow( cis'' d'') b'\staccato( gis'\staccato e'\staccato) d'\staccato b\staccato gis\staccato^4 e\staccato^1 b\staccato d'\staccato | % 33
  c'!16\trill( b c') a\staccato( c'\staccato e'\staccato) \clef treble <a' a''>8\staccato\tenuto\downbow <a' a''>\staccato\tenuto\upbow( <a' a''>\staccato\tenuto\upbow) | % 34
  \clef alto c''16\trill\downbow( b' c'') a'\staccato( fis'\staccato d'\staccato) c'\staccato a\staccato fis\staccato^4 d\staccato a\staccato c'\staccato | % 35
  b16\trill( a b) g( b d'^0) \clef treble <g' g''>8 <g' g''>\staccato( <g' g''>\staccato) | % 36
  e''16^2_"D"\trill\downbow( dis'' e'') c'^\staccato^1^\upbow_( c'''^\staccato^3^\downbow e''^\staccato^2^\upbow) d''!^2\trill( cis'' d'') b^\staccato^1_( b''^\staccato^3 d''^\staccato^2) | % 37
  \stemDown c''16^2\trill( b' c'') a^\staccato^1_( a''^\staccato^3 c''^\staccato^2) \clef alto b'^2\trill( a' b') g^\staccato^1_( g''^\staccato^3 b'^\staccato^2) | % 38
  a'16^2\trill( gis' a') c^\staccato_( c''^\staccato b'^\staccato) a'\trill( gis' a') cis^\staccato^1_( a'^\staccato^4 g'^\staccato) \stemNeutral | % 39
  \clef alto fis'16\f\trill( e' fis') d\tenuto fis\tenuto a\tenuto \clef treble <d'' d'''>8\tenuto\downbow <d'' d'''>\tenuto\upbow <d'' d'''>\tenuto\upbow | % 40
  \clef alto g'16_2\f\trill( fis' g') ees\tenuto_1 g\tenuto bes\tenuto \clef treble <cis'' cis'''>8\tenuto\downbow <cis'' cis'''>\tenuto\upbow <cis'' cis'''>\tenuto\upbow | % 41
  \clef alto fis'16\f\trill( e' fis') d\tenuto fis\tenuto a\tenuto \clef treble <d'' d'''>8\tenuto\downbow <d'' d'''>\tenuto\upbow <d'' d'''>\tenuto\upbow | % 42
  \clef alto g'16_2\f\trill( fis' g') ees\tenuto_1 g\tenuto bes\tenuto \clef treble <cis'' cis'''>8\tenuto\downbow <cis'' cis'''>\tenuto\upbow <cis'' cis'''>\tenuto\upbow | % 43
  \clef alto fis'16^2\trill( e' fis') d'\staccato^4( a\staccato fis\staccato) d'_2\trill( cis' d') a\staccato_1( fis\staccato d\staccato) | % 44
  fis'16^2\trill( e' fis') d'\staccato( a\staccato fis\staccato) d'_2\trill( cis' d') a\staccato_1(_\markup \italic "cresc." fis\staccato d\staccato) | % 45
  <ees ees'>8_\tenuto\f <ees ees'>_\tenuto <ees ees'>_\tenuto <g g'>^\tenuto <g g'>^\tenuto <g g'>^\tenuto | % 46
  <bes bes'>8\tenuto <bes bes'>\tenuto( <bes bes'>\tenuto) <ees'_1 ees''^4> bes'!16^4\downbow g'^2 ees'^4 d'^3 | % 47
  cis'16^2( e'^4) g'\staccato^1( bes'\staccato) d'( fis'!) a'\staccato( d''\staccato^4) a'\staccato^2 f'\staccato d'\staccato c'\staccato | % 48
  b!16^1( d') g'\staccato( b'\staccato) c'^1( e') g'\staccato( c''\staccato^4) g'\staccato^2 e'\staccato c'\staccato b\staccato | % 49
  ais16^2_"G"( cis'^4) e'\staccato^1( g'\staccato^3) b^1( dis'^3) fis'\staccato( b'\staccato) a!^1( dis') fis'\staccato( b'\staccato^4) | % 50
  g16^0( b) e'\staccato( g'\staccato) a( c') e'\staccato( g'\staccato) ais^2( cis'^4) e'\staccato^1( g'\staccato^3) | % 51
  b16( e') g'\tenuto b'\tenuto e''8\tenuto b16_\markup \italic "poco rit."( dis'^1) fis'\tenuto b'\tenuto dis''8\tenuto | % 52
  r4. e16\f\trill^\markup \italic "a tempo"( dis e) fis\staccato( g\staccato fis\staccato) | % 53
  e16\trill( dis e) fis\staccato( g\staccato a\staccato) b^\trillSharp( ais b) cis'\staccato( dis'\staccato b\staccato) | % 54
  e'16^2_"D"\trill( dis' e'^1) fis'\staccato( g'\staccato a'\staccato) b'^2\trill( ais' b'^1) cis''\staccato( dis''\staccato b'\staccato) | % 55
  \clef treble e''16^2_"A"\trill( dis'' e'') fis''\staccato^1( g''\staccato a''\staccato) <b'_1 b''^4>8\staccato <b' b''>\staccato\tenuto( <b' b''>\staccato\tenuto) | % 56
  <e' e''>8\downbow \clef alto e4\downbow r4. \bar ":|." % 57
  \voiceOne b'4.^3(\=1( c''8 a' b') | % 58
  g'4.( d'8 d''^4 c''^3)\=1) | % 59
  b'4.^3(\=1( c''8 a' b') | % 60
  g'4.( d'8 b'^1 c'')\=1) | % 61
  d''4.(\=1( e''8 d'' cis'') | % 62
  d''4.( b'8^2 d'' c''!)\=1) | % 63
  b'4(\=1( a'8~ a' b' a') | % 64
  a'4.^1( d''8 cis''^4 c''^3)\=1) | % 65
  b'4.^3(\=1( c''8 a' b') | % 66
  g'4.( d'8 d''^4 c''^3)\=1) | % 67
  b'4.^3(\=1( c''8 a' b') | % 68
  g'4.( d'8 b'^1 c'')\=1) | % 69
  d''4.(\=1( e''8 d'' cis'') | % 70
  d''4( b'8^2~ b'4 a'8)\=1) | % 71
  g'4.^1(\=1( fis'8^1 g'^1 a') | % 72
  g'2.\=1) | % 73
  \clef treble <d''^2 b''^3>4. <b' g''>8( <c'' a''> <cis'' ais''>) | % 74
  <d'' b''^3>4. <b' g''^2>8( <c''! a''!> <cis'' ais''^3>) | % 75
  <d'' b''^3>4. <e'' c'''!^4>8( <d'' b''> <cis'' ais''^3>) | % 76
  <d'' b''^3>4. <b' g''^2> | % 77
  \clef alto <b^2 d''^3>4. <c' e''^3>8( <b d''^3> <ais cis''^3>) | % 78
  <b^2 d''^3>4. <g^2 b'^3>8( <fis^2 a'^3> <e^2 g'^3>) | % 79
  <b g'>4. <c' fis'>8( <c' g'> <c' a'>) | % 80
  \oneVoice <g b g'>8\downbow <g b g'>\downbow <g b g'>\downbow <g b g'>4\downbow r8 \bar "||" % 81
}

"viola-20-lower" = \absolute {
  \key g \major \numericTimeSignature \time 6/8
  \voiceTwo
  g2._0_\markup \italic "dolce" | % 1
  g2. | % 2
  g2. | % 3
  g2. | % 4
  g2. | % 5
  g2. | % 6
  c'4._1 cis' | % 7
  d'4. r | % 8
  g2. | % 9
  g2. | % 10
  g2. | % 11
  g2. | % 12
  g2. | % 13
  g4. c'_1 | % 14
  d'4._2 d'8 r r | % 15
  g2. | % 16
  g4.\f g8 g g | % 17
  g4. g8 g g | % 18
  g4. g8 g g | % 19
  g4. g | % 20
  g4. g8_0 g_0 g_0 | % 21
  g4._0 g8_0 g_0 g_0 | % 22
  d4. d8 d d | % 23
  s2. | % 24
  s2. | % 25
  s2. | % 26
  s2. | % 27
  s2. | % 28
  s2. | % 29
  s2. | % 30
  s2. | % 31
  s2. | % 32
  s2. | % 33
  s2. | % 34
  s2. | % 35
  s2. | % 36
  s2. | % 37
  s2. | % 38
  s2. | % 39
  s2. | % 40
  s2. | % 41
  s2. | % 42
  s2. | % 43
  s2. | % 44
  s2. | % 45
  s2. | % 46
  s2. | % 47
  s2. | % 48
  s2. | % 49
  s2. | % 50
  s2. | % 51
  s2. | % 52
  s2. | % 53
  s2. | % 54
  s2. | % 55
  s2. | % 56
  s2. | % 57
  g2._0_\markup \italic "dolce" | % 58
  g2. | % 59
  g2. | % 60
  g2. | % 61
  g2. | % 62
  g2. | % 63
  c'4._1 cis' | % 64
  d'4. r | % 65
  g2. | % 66
  g2. | % 67
  g2. | % 68
  g2. | % 69
  g2. | % 70
  g4. c'_1 | % 71
  d'4._2 d'8 r r | % 72
  g2. | % 73
  g4.\f g8 g g | % 74
  g4. g8 g g | % 75
  g4. g8 g g | % 76
  g4. g | % 77
  g4._0 g8_0 g_0 g_0 | % 78
  g4._0 g8_0 g_0 g_0 | % 79
  d4. d8 d d | % 80
  s2. \bar "||" % 81
}
