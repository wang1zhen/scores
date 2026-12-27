\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 8–10 页

"viola-03" = \absolute {
  \clef alto \key a \minor \numericTimeSignature \time 4/4
  \tempo "Sostenute"
  \onString "GC" <a_1 a'^4>2\startTextSpan <b_1 b'^4>4 <c'_1 c''^4> | % 1
  \stemUp e'2.^3^\fing "(4)"^\trill \stemNeutral r4 | % 2
  <c'_1 c''^4>2 <d'_1 d''^4>4 <e'_1 e''^4> | % 3
  \stemUp g'2.^3^\fing "(4)"^\trill \stemNeutral r4 | % 4
  <f'_1 f''^4>4( <e' e''>16 <d' d''>^\accent <c' c''> <b b'>^\accent <a a'> <gis gis'>^\accent <f f'> <e e'>^\accent <d d'>8) <f'_1 f''^4> | % 5
  <e'_1 e''^4>4( <d' d''>16 <c' c''>^\accent <b b'> <a a'>^\accent <g! g'!> <f f'> <e e'> <d d'>_\accent <c_0 c'^3>8) <e'_1 e''^4> | % 6
  <d'_1 d''^4>4( <c' c''>16 <b b'> <a a'> <gis gis'> <c' c''>4 <b b'>16 <a a'> <f f'> <dis dis'>) | % 7
  \slashedGrace { <dis_1 dis'^3>8^( } \stemUp e'2.^\fing "(4)")^\trill \stopTextSpan r4 | % 8
  \clef treble <a'_1 a''^4>2 <b'_1 b''^4>4 <c''_1 c'''^4> | % 9
  \stemUp e''2.^3^\fing "(4)"^\trill \stemNeutral r4 | % 10
  <c''_1 c'''^4>2 <d''_1 d'''^4>4 <e''_1 e'''^4> | % 11
  \stemUp g''2.^3^\fing "(4)"^\trill \stemNeutral r4 | % 12
  <gis'_1 gis''^4>2( <f''_1 f'''^4>) | % 13
  <e''_1 e'''^4>4\upbow <a'_1 a''^4>4. <b' b''>16( <a' a''> \tuplet 5/4 { <b' b''> <c'' c'''> <d'' d'''> <e'' e'''> <f'' f'''>) } | % 14
  \slashedGrace { <f''_1 f'''^4>8(\downbow } <c''_1 c'''^4>2) \slashedGrace { <c''_1 c'''^3>8^(\upbow } \stemUp b''2^3)^\trill \stemNeutral | % 15
  <a'_1 a''^3>2 r4 \clef alto <cis_1 cis'^4>( | % 16
  <d d'>16 <e e'> <f f'> <g g'> <a a'> <b! b'!> <cis' cis''> <d' d''>) \stemUp e''2^3(^\trill \stemNeutral | % 17
  <f'_1 f''^3>4) <d_1 d'^4>~(\downbow_\accent \tuplet 3/2 { <d d'>8 <f'^1 f''^4>) <e' e''>(\upbow } \tuplet 3/2 { <f' f''> <d' d''> <bes bes'>) } | % 18
  <a_1 a'^4>2 \slashedGrace { <c'_2 c''^4>8^( } \stemUp b'!2^3)^\trill \stemNeutral | % 19
  <a_1 a'^3>2 \stemUp f''^3^\trill \stemNeutral | % 20
  \stemUp d''2^3^\trill \p \stemUp e''^3^\trill \stemNeutral | % 21
  \stemUp a'2^0^\trill\pp \stemUp f'^3^\trill \stemNeutral | % 22
  \stemUp d'2^3^\trill \stemNeutral \stemUp e'^3^\trill \stemNeutral | % 23
  a2._1^\trill\fermata r4 \clef treble \bar ".|:" % 24
  \slurUp \key a \major \time 3/8 \tempo "Presto" a16\downbow(_1\p_\markup \italic "legato" cis'_4 e' a'_0 cis'' a' | % 25
  dis'16_1 e'_1 dis'' e'' bis' d'' | % 26
  cis''16^1 gis' b'! a' eis'^1 gis'^2 | % 27
  fis'16 cis' e'! d' ais_1 b)_2 | % 28
  \clef alto gis16(_1 b_2 f e gis_1 b_3 | % 29
  \clef treble d'16_0 f'_2 e' gis'_4 b' cis'' | % 30
  e''16 d'' ais'_1 b'_1 gis'_4 f' | % 31
  dis'16_1 fis'!_3 e'_2 cis'_4 gis_1 a)_1 | % 32
  cis''16( b' gis' fis' eis' d'' | % 33
  bis'16 cis'' gis' a' eis'^2 fis'^3 | % 34
  b'!16 a'_0 fis'_3 e'_2 dis'_1 cis''_3 | % 35
  ais'16_1 b'_2 fisis'_3 gis'_4 dis'_1 e')_2 | % 36
  cis''16(_3^"A" a'_0 e''_4 cis''_3 b'_2 gis\staccato)^1 | % 37
  \clef alto a'16(^3 fis'^1 cis''^4 a'^3 gis'^2 e\staccato)^1 | % 38
  \clef treble a16(^1_\accent e' cis' b ais_\accent fis' | % 39
  dis'16^4 cis' b^1_\accent gis' e' dis') | % 40
  cis'16(_\accent a' fis'^2 e' dis'^1_\accent b'^2 | % 41
  gis'16^4 fis'^3 e'^2_\accent e'' dis'' d'') | % 42
  b'16( c'' e'' c'' g' e' | % 43
  \clef alto c'16 e' b e' ais)^2 e''( | % 44
  b'16 gis' b gis a fis | % 45
  e16) \clef treble e''( dis'' e'' cisis''^3 dis'' | % 46
  bis'16_2 cis'' ais' b'_1 gis' a' | % 47
  fisis'16_3 gis'! eis'_2 fis' dis' e'_1 | % 48
  \clef alto bis16 cis' b gis a fis | % 49
  e8) e'\downbow r \bar ":|." % 50
  e16\downbow( gis_4 b e' gis' e' | % 51
  b'16 gis' e'' b' gis' e') | % 52
  e16( g b e' g' e' | % 53
  \clef treble b'16^3 g'^1 e''^4_"D" b'^1 g'^3 e')^1 | % 54
  f'16(^2 f'' e'^2 f'' d'^1 f'' | % 55
  c'16^1 f'' b^1 f'' a^1 f'') | % 56
  \slurDown \clef alto g16(^0 a g e f d | % 57
  c16) \slurUp \clef treble g''(^\accent fis'' g'' e'' c'' | % 58
  a'16 f''^\accent e'' f'' d'' b' | % 59
  gis'!16^2 e''^\accent dis'' e'' c'' a'^4 | % 60
  f'16)^2 \slurDown d''(_\accent cis''! d'' bes' g' | % 61
  e'16 c''_\accent b' c'' bes' g') | % 62
  f'16( a' e' a' d' a' | % 63
  c'16 a' bes a' a a') | % 64
  \slurUp d'16( f' c' f' bes f' | % 65
  \clef alto a16 f' g^0 f' f^1 f')^4 | % 66
  \clef treble bes16\staccato(^1 bes'_\accent a' bes' fis' d'_0 | % 67
  b!16_2 aes'_\accent g' aes' f'_2 d'_0 | % 68
  c'16_1 c''_\accent b' c'' g' e'_4 | % 69
  cis'!16_2 bes'_\accent a' bes' g' e')_4 | % 70
  d'16(_0 a'_3 fis' d'_0 bes' g' | % 71
  d'16_0 c''_3 a' d'_0 d'' bes') | % 72
  \slurDown c'16(^1 g'^4 e' c' a' f' | % 73
  c'16 bes' g' c' c'' aes') | % 74
  \slurUp bes16(^1 f'^4 d'^3 bes g' ees' | % 75
  \clef alto bes16 aes' f' d' aes^1 f) | % 76
  ees16\downbow( g_0 bes ees' g' ees' | % 77
  \clef treble a!16_2 bes_1 a' bes' fis'! aes' | % 78
  g'16 d'_0 f'_2 ees' b! d'! | % 79
  \clef alto c'16 g bes aes f ees) | % 80
  d16(_2 f_4 aes ces' bes d'_0 | % 81
  \clef treble f'16 aes'^2 ces'' bes' d'' f'' | % 82
  aes''16 f'' d'' bes' ces'' aes' | % 83
  fis'!16_1 aes' g') d'(_0 f'_2 ees' | % 84
  b!16 d' c' e'! g' f' | % 85
  cis'!16_1 ees' d' fis'!_1 aes' g' | % 86
  d'16_0 f' ees' des'' bes' g') | % 87
  \slurDown ees''16( c'' aes' ees' c' aes) | % 88
  ees''16( ces'' aes' ees' ces' aes) | % 89
  \slurUp e''!16( b'! gis'! e'! b! gis! | % 90
  \clef alto e16_1 e'_4 dis'_3 e' d' b) | % 91
  \clef treble a16( cis' e' a' cis'' a' | % 92
  dis'16 e' dis'' e'' bis' d'' | % 93
  cis''16_1 gis' b' a' eis'_1 gis'_3 | % 94
  \clef alto fis'16_2 dis'_1 c' a fis_4 e)_2 | % 95
  dis16(_2 fis_4 a_1 c' dis'_1 fis' | % 96
  \clef treble a'16^2 c'' dis'' fis'' dis'' a''^3 | % 97
  fis''16 c'''^4 a'' fis''^1 dis''^1 fis'' | % 98
  e''16) a''(^4 gis'' a'' fisis''^3 gis'' | % 99
  eis''16 fis'' dis''^2 e'' cis'' d'') | % 100
  bis'16(_1 cis'' ais'_1 b'_1 gis' a' | % 101
  dis'16_1 fis'_2 e' cis' d' b) \clef alto \bar "||" % 102
  \slurNeutral \time 4/4 \key a \minor \tempo "Sostenute" \onString "GC" <a_1 a'^4>2\startTextSpan\f <b_1 b'^4>4 <c'_1 c''^4> | % 103
  \stemUp e'2.^3^\trill \stemNeutral r4 | % 104
  <b_1 b'^4>2 <d'_1 d''^4>4 <c'_1 c''^4> | % 105
  \stemUp a'2.^3^\trill \stemNeutral r4 | % 106
  \clef treble <a'_1 a''^4>2 <b'_1 b''^4>4 <c''_1 c'''^4> | % 107
  <d''_1 d'''^4>4( <d'_0 d''^3>) \tuplet 3/2 { <f''_1 f'''^4>8( <e'' e'''>) <g'' g'''>(^\accent } \tuplet 3/2 { <f'' f'''> <d'' d'''> <bes' bes''>) } | % 108
  <a'_1 a''^4>2\stopTextSpan \clef alto \stemUp e''^3^\trill \stemNeutral | % 109
  \stemUp \chordLeft a'2.^3^\trill \stemNeutral r4 | % 110
  \stemUp e''2^3^\trill \stemNeutral \stemUp e'^3^\trill \stemNeutral | % 111
  a2._1^\trill r4\fermata \bar "|." % 112
}

"viola-03-lower" = \absolute {
  \key a \minor \numericTimeSignature \time 4/4
  \voiceTwo
  s1 | % 1
  e2._1_\fing "(2)"_\trill s4 | % 2
  s1 | % 3
  g2._1_\fing "(2)"_\trill s4 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  e2._\fing "(2)"_\trill s4 | % 8
  s1 | % 9
  e'2._1_\fing "(2)"_\trill s4 | % 10
  s1 | % 11
  g'2._1_\fing "(2)"_\trill s4 | % 12
  s1 | % 13
  s1 | % 14
  s2 b'2_1_\trill | % 15
  s1 | % 16
  s2 e'2_1_\trill | % 17
  s1 | % 18
  s2 b!2_1_\trill | % 19
  s2 f'2_1_\trill | % 20
  d'2_1_\trill e'2_1_\trill | % 21
  \chordLeft a'2^3_\trill f2_1_\trill | % 22
  d2_1_\trill e2_1_\trill | % 23
  s1 | % 24
  \key a \major \time 3/8 s4. | % 25
  s4. | % 26
  s4. | % 27
  s4. | % 28
  s4. | % 29
  s4. | % 30
  s4. | % 31
  s4. | % 32
  s4. | % 33
  s4. | % 34
  s4. | % 35
  s4. | % 36
  s4. | % 37
  s4. | % 38
  s4. | % 39
  s4. | % 40
  s4. | % 41
  s4. | % 42
  s4. | % 43
  s4. | % 44
  s4. | % 45
  s4. | % 46
  s4. | % 47
  s4. | % 48
  s4. | % 49
  s4. | % 50
  s4. | % 51
  s4. | % 52
  s4. | % 53
  s4. | % 54
  s4. | % 55
  s4. | % 56
  s4. | % 57
  s4. | % 58
  s4. | % 59
  s4. | % 60
  s4. | % 61
  s4. | % 62
  s4. | % 63
  s4. | % 64
  s4. | % 65
  s4. | % 66
  s4. | % 67
  s4. | % 68
  s4. | % 69
  s4. | % 70
  s4. | % 71
  s4. | % 72
  s4. | % 73
  s4. | % 74
  s4. | % 75
  s4. | % 76
  s4. | % 77
  s4. | % 78
  s4. | % 79
  s4. | % 80
  s4. | % 81
  s4. | % 82
  s4. | % 83
  s4. | % 84
  s4. | % 85
  s4. | % 86
  s4. | % 87
  s4. | % 88
  s4. | % 89
  s4. | % 90
  s4. | % 91
  s4. | % 92
  s4. | % 93
  s4. | % 94
  s4. | % 95
  s4. | % 96
  s4. | % 97
  s4. | % 98
  s4. | % 99
  s4. | % 100
  s4. | % 101
  s4. | % 102
  \time 4/4 \key a \minor s1 | % 103
  e2._1_\trill s4 | % 104
  s1 | % 105
  a2._1_\trill s4 | % 106
  s1 | % 107
  s1 | % 108
  s2 e'2_1_\trill | % 109
  a'2._0_\trill s4 | % 110
  e'2_1_\trill e2_1_\trill | % 111
  s1 \bar "|." % 112
}
