\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 53–54 页

"viola-21" = \absolute {
  \clef alto \key d \major \numericTimeSignature \time 4/4 \partial 16
  \voiceOne
  \oneVoice d16 | % 0
  \afterGrace d1\fermata^(_\=1( { a16 fis'\=1) } | % 1
  \barLength 3/4 d''8)\upbow r8 r4 r4\fermata \bar "||" % 2
  \continueBar \partial 4 \tempo "Amoroso" <a_2 fis'^3>8.(^"GC"_\markup \italic "con espressione" <g_2 e'^3>16) | % 3
  \barLength 4/4 <g e'>4_( <fis_1 d'^2>4.) <fis d'>8^( <b_3 g'^4> <a_3 fis'^4>) | % 4
  <fis_1 dis'^2>4_( <g_1 e'^2>2) \stemUp \tuplet 3/2 4 { <a_2 fis'^3>8_( \clearScript <g_2 e'^3> <fis_1 d'^2>) } \stemNeutral | % 5
  <fis_2 d'^3>4_( <e_1 cis'^2>4.) <b_3 g'^4>8^( <a_2 fis'^3> <g_1 e'^2>) | % 6
  <eis_1 cis'^2>4_( <fis_1 d'^2>2) <a_1 fis'>8.^( <cis' a'^4>16) | % 7
  <cis' a'>4^(^\=1( <b_2 g'^3>8[\=1) r16 <b g'^4>16]) <b g'>4^(^\=1( <a_1 fis'^2>8[\=1) r16 <a fis'>16]) | % 8
  <a fis'>8\tenuto <gis_2 eis'^3>\tenuto <g_2 e'^3>4._\accent \stemUp <e_1 cis'^2>8_( <a fis'^4> <g_2 e'^3>) \stemNeutral | % 9
  <fis_2 d'^3>16^( <g e'> <a fis'>) <b g'>^( <cis' a'> <d' b'> <e' cis''>) <fis' d''>^( <a_3 cis'^1>4) \afterGrace <e_2 b^2>4\trill\upbow^( { a16 b) } | % 10
  \barLength 61/64 a8[ b64( cis' d' e' fis' gis'^1 a' b' cis'' \clef treble d'' e'' fis''^3 gis''^1 a'' b''^1 cis''' d'''^1 e''' fis''' gis'''^4 a''']\flageolet^4) \clef alto a8^3 r8 <a'_2 fis''^3>8.( <g'_2 e''^3>16) | % 11
  \barLength 4/4 <g' e''>4( <fis'_1 d''^2>4.) <fis' d''>8( <b'_3 g''^4> <a'_3 fis''^4>) | % 12
  <fis'_1 dis''^2>4( <g'_1 e''^2>2) \tuplet 3/2 4 { <a'_2 fis''^3>8( \clearScript <g'_2 e''^3> <fis'_1 d''^2>) } | % 13
  <fis'_2 d''^3>4( <e'_1 cis''^2>4.) <b'_3 g''^4>8( <a'_2 fis''^3> <g'_1 e''^2>) | % 14
  <eis'_1 cis''^2>4( <fis'_1 d''^2>2) \clef treble <a'_1 fis''^2>8.( <cis''_3 a''^4>16) | % 15
  <cis'' a''>4(\=1( <b'_3 g''^4>8[\=1) r16 <b' g''>16]) <b' g''>4(\=1( <a'_2 fis''^3>8[\=1) r16 <a' fis''>16]) | % 16
  \clef alto <a' fis''>8\tenuto <gis'_2 eis''^3>\tenuto <g'_2 e''^3>4.\accent <e'_1 cis''^2>8( <a'_3 fis''^4> <g' e''>) | % 17
  <fis'_1 d''^2>16( \clef treble <g'_2 e''^3> <a' fis''>) <b' g''>( <cis'' a''> <d'' b''> <e'' cis'''>) <fis'' d'''>( <a'_4 cis''^2>4) \afterGrace <e' b'>4\trill\upbow_( { a'16 b') } | % 18
  a'8[ a''64(^4 gis''^3 g''^2 fis''^1 f''^3 e''^2 dis''^1 d''^3 \clef alto cis''^2 c''^1 b'^2 bes'^1 a'^0 gis'^4 g'^3 fis'^2 f'^1 e'^2 dis'^1 d'^0 cis'!^4 c'^3 b^2 bes]^2) a8^1\downbow r8 \onString "GC" <a_2 fis'!^3>8.(\startTextSpan\upbow <g!_1 e'^2>16) | % 19
  <g e'>4_( <fis_1 dis'^2>4.) \stemDown <c'_3 a'^4>16^([ <b_2 g'^3>]) <b g'>^([ <a_1 fis'^2>]) <a fis'>^([ <fis_1 dis'!^2>]) \stemNeutral | % 20
  \tuplet 3/2 4 { \stemDown \slurUp \tupletDown <fis dis'>8 \clearScript <a_1 fis'^2>( <gis_1 eis'^2>) } <g_1 e'^2>4(~ \tuplet 6/4 2 { <g e'>8[ <b_3 g'^4>) <a_2 fis'^3>\tenuto( <gis eis'>\tenuto <g e'>\tenuto <fis d'>])\tenuto } \stemNeutral \slurNeutral \tupletNeutral | % 21
  <fis_2 d'^3>4_( <e_1 cis'^2>4.) <b_3 g'^4>8\tenuto <a_2 fis'^3>( <g_1 e'^2>) | % 22
  \stemUp \tuplet 3/2 4 { <g e'>8_( \clearScript <eis_1 cis'^2> <fis_1 d'^2>) } \stemNeutral <fis d'>2 <a_1 fis'^2>8( <cis'_3 a'^4>) | % 23
  <cis'_3 a'^4>8([ <b g'>16]) r16 <b g'>8([ <a_2 fis'^3>16]) r16 <a fis'>8([ <gis_2 eis'^3>16]) r16 <gis eis'>8([ <a_2 fis'^3>16]) r16 | % 24
  <a_2 fis'^3>8\tenuto <gis_2 eis'^3>\tenuto <g_2 e'^3>4. \stemUp <e_2 cis'^3>8_( <fis_2 d'^3> <fis_3 ais^1>) \stemNeutral | % 25
  \stemDown <g_3 b^1>16\tenuto^( <a_4 cis'^2>\tenuto <b_3 d'^1>)\tenuto <cis'_4 e'^2>\tenuto^( <d'_3 fis'^1>\tenuto <e'_4 g'^2>\tenuto <fis'_3 a'^1>)\tenuto <g' b'>\downbow( \voiceOne d'4^2) \afterGrace cis'4\trill^1\stopTextSpan_( { b16 cis') } \oneVoice | % 26
  \barLength 17/16 d8[^1 e64( fis g^0 a b cis' d'^0 e' fis' g'^1 a' b' cis'' d'' e'' \clef treble fis''^1 g'' a''^1 b'' cis'''^1 d''' e'''^1 fis''' g'''^1 a'''^2 b'''^3 cis''''^4 d'''']^4) \clef alto d8 r8 \clef treble <a'_2 fis''^3>8.[( <g'_1 e''^2>16]) | % 27
  \barLength 4/4 <g' e''>4^( <fis'_1 dis''^2>4.) <c''_3 a''^4>16([ <b'_2 g''^3>]) <b' g''>([ <a'_1 fis''^2>]) <a' fis''>([ <fis'_1 dis''!^2>]) | % 28
  \tuplet 3/2 4 { <fis' dis''>8 \clearScript <a'_1 fis''^2>( <gis'_1 eis''^2>) } <g'_1 e''^2>4(~ \tuplet 6/4 2 { <g' e''>8[ <b'_3 g''^4>) <a'_2 fis''^3>\tenuto( <gis' eis''>\tenuto <g' e''>\tenuto <fis' d''>])\tenuto } | % 29
  <fis'_2 d''^3>4_( <e'_1 cis''^2>4.) <b'_3 g''^4>8\tenuto <a'_2 fis''^3>( <g'_1 e''^2>) | % 30
  \stemUp \tuplet 3/2 4 { <g' e''>8_( \clearScript <eis'_1 cis''^2> <fis'_1 d''^2>) } \stemNeutral <fis' d''>2 <a'_1 fis''^2>8( <cis''_3 a''^4>) | % 31
  <cis'' a''>8([ <b'_3 g''^4>16]) r16 <b' g''>8([ <a'_2 fis''^3>16]) r16 <a' fis''>8([ <gis'_2 eis''^3>16]) r16 <gis' eis''>8([ <a'_2 fis''^3>16]) r16 | % 32
  <a' fis''>8\tenuto <gis'_2 eis''^3>\tenuto <g'_2 e''^3>4.\accent \stemUp <e'_2 cis''^3>8_( <fis'_2 d''^3> <fis'_2 ais'^1>) \stemNeutral | % 33
  <g'_3 b'^1>16\tenuto( <a'_4 cis''^2>\tenuto <b'_3 d''>)\tenuto <cis'' e''^1>\tenuto( <d''_3 fis''^1>\tenuto <e'' g''>\tenuto <fis''_3 a''^1>)\tenuto <g'' b''>\downbow( \voiceOne d''4^3) \afterGrace cis''4\trill^2_( { b'16 cis'') } \oneVoice | % 34
  \clef alto \tempo "Presto" d16\staccato d''\staccato( cis''\staccato b'\staccato a'\staccato g'\staccato fis'\staccato e'\staccato d'\staccato^0 cis'\staccato b\staccato a\staccato g\staccato^0 fis\staccato e\staccato d\staccato) | % 35
  fis\staccato^2 fis''\staccato^4( e''\staccato d''\staccato cis''\staccato b'\staccato a'\staccato g'\staccato fis'\staccato e'\staccato d'\staccato cis'\staccato b\staccato a\staccato g\staccato fis\staccato) | % 36
  a\staccato^2^"C" \clef treble a''\staccato^4( g''\staccato fis''\staccato e''\staccato d''\staccato cis''\staccato b'\staccato \clef alto a'\staccato g'\staccato fis'\staccato e'\staccato d'\staccato cis'\staccato b\staccato a\staccato) | % 37
  d'8^2^"C" \clef treble d'''16\staccato^4(_\markup \italic "restez" cis'''\staccato b''\staccato a''\staccato g''\staccato fis''\staccato e''\staccato d''\staccato cis''\staccato b'\staccato a'\staccato g'\staccato fis'\staccato e'\staccato) | % 38
  d'16_(_2^"C" fis' a') d''\staccato^( fis''\staccato a''\staccato d'''\staccato^3 fis'''\staccato^4) cis'_(_1^"C" e' a') cis''\staccato^( e''\staccato^2 a''\staccato cis'''\staccato^2 e'''\staccato^4) | % 39
  b16_(_1^"C" d' gis') b'\staccato^( d''\staccato^2 gis''\staccato b''\staccato^3 d'''\staccato^4) a_(^1^"C" cis' e') a'\staccato^( cis''\staccato e''\staccato a''\staccato^2 cis'''\staccato^4) | % 40
  \clef alto d16\staccato fis''\staccato^4( d''\staccato^2 a'\staccato fis'\staccato d'\staccato_0 a\staccato_1 fis\staccato) e\staccato e'_(^4 cis'^3 a) e\staccato d'_( b g!) | % 41
  a16\staccato a'\staccato^1( b'\staccato cis''\staccato \clef treble d''\staccato e''\staccato fis''\staccato gis''\staccato^1 a''\staccato b''\staccato^1 cis'''\staccato d'''\staccato^1 e'''\staccato fis'''\staccato gis'''\staccato^4 a'''\staccato^4\flageolet) | % 42
  a'16(^2 fis'' dis'') c''\staccato \clef alto a'( c'' a') fis'\staccato^4 dis'(^2 fis' dis') c'!\staccato^4^"C" a_(_3 c'_4 a_3) fis\staccato | % 43
  g\staccato^2 e''\staccato^4( d''\staccato c''\staccato b'\staccato a'\staccato^0 g'\staccato fis'\staccato e'\staccato d'\staccato^0 c'\staccato b\staccato a\staccato g\staccato_0 fis\staccato_2 e\staccato) | % 44
  g'16(^2 e'' cis'') bes'\staccato g'( bes' g') e'\staccato^4 cis'!(^2 e' cis') bes\staccato^4 g_(_3 bes_4 g_3) e\staccato | % 45
  fis\staccato d''\staccato^3( cis''\staccato b'\staccato a'\staccato^0 g'\staccato fis'\staccato e'\staccato d'\staccato_0 cis'\staccato b\staccato a\staccato g\staccato_0 fis\staccato e\staccato d\staccato) | % 46
  g16_(_0 b d'_0) b\staccato gis_(_1 b_3 e'_2) b\staccato a( cis' e') cis'\staccato ais(^1 cis' fis') cis'\staccato | % 47
  b16(^1 d' g') d'\staccato cis'(^1 e' a') e'\staccato d'(^1 fis' a') fis'\staccato d'(^2 f' gis') b'\staccato | % 48
  cis'16(^1 e' a') cis''\staccato c'(^2 ees' fis') a'\staccato b(^1 d' g'!) b'\staccato b(^2 d' eis') gis'\staccato | % 49
  ais16(^1 cis' fis') ais'\staccato a(^2 c' dis') fis'\staccato gis(^1 b^3 e'^2) gis'\staccato^4 g(^0 cis'^4 e') g'\staccato | % 50
  fis16_(_4 a d'_0) fis'\staccato g(^0 b e') g'\staccato a( d' fis') a'\staccato a( cis' e') a'\staccato | % 51
  d\staccato d''\staccato( cis''\staccato b'\staccato a'\staccato g'\staccato fis'\staccato e'\staccato d'\staccato cis'\staccato b\staccato a\staccato g\staccato fis\staccato e\staccato d\staccato) | % 52
  fis\staccato^2 fis''\staccato^4( e''\staccato d''\staccato cis''\staccato b'\staccato a'\staccato g'\staccato fis'\staccato e'\staccato d'\staccato cis'\staccato b\staccato a\staccato g\staccato fis\staccato) | % 53
  a\staccato^2 \clef treble a''\staccato( g''\staccato fis''\staccato e''\staccato d''\staccato cis''\staccato b'\staccato \clef alto a'\staccato g'\staccato fis'\staccato e'\staccato d'\staccato cis'\staccato b\staccato a\staccato) | % 54
  d'\staccato^4_"C" d''\staccato^1(_"A" e''\staccato fis''\staccato^1 \clef treble g''\staccato a''\staccato^1 b''\staccato cis'''\staccato d'''\staccato) fis''\staccato(_"D" g''\staccato a''\staccato_"A" b''\staccato cis'''\staccato^1 d'''\staccato e'''\staccato) | % 55
  fis'''16\staccato a''\staccato(_"D" b''\staccato cis'''\staccato_"A" d'''\staccato e'''\staccato^1 fis'''\staccato g'''\staccato_2 a'''8[^3) \clef alto <a e' cis''>] r8 r8 | % 56
  <d a fis' d''>8[\downbow r8 <d a fis' d''>]\downbow r8 <d a fis' d''>\downbow r8 r4 \bar "|." % 57
}

"viola-21-lower" = \absolute {
  \key d \major \numericTimeSignature \time 4/4 \partial 16
  \voiceTwo
  s16 | % 0
  s1 | % 1
  \barLength 3/4 s2. | % 2
  \partial 4 s4 | % 3
  \barLength 4/4 s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  \onString "" s16\startTextSpan s4 s8 s16\stopTextSpan s2 | % 10
  \barLength 61/64 s2 s4 s8 s16 s64 | % 11
  \barLength 4/4 s1 | % 12
  s1 | % 13
  s1 | % 14
  s1 | % 15
  s1 | % 16
  s1 | % 17
  s16 \onString "" s16\startTextSpan s4 s16 s16\stopTextSpan s2 | % 18
  s1 | % 19
  s1 | % 20
  s2 \tuplet 6/4 2 { s8 s \holdAbove "" s\startTextSpan s s\stopTextSpan s } | % 21
  s1 | % 22
  s1 | % 23
  s1 | % 24
  s1 | % 25
  s2 a4_3 a4_3 | % 26
  \barLength 17/16 s1 s16 | % 27
  \barLength 4/4 s1 | % 28
  s2 \tuplet 6/4 2 { s8 s \onString "" s\startTextSpan s s\stopTextSpan s } | % 29
  s1 | % 30
  s1 | % 31
  s1 | % 32
  s1 | % 33
  s2 a'4_2 a'4_4 | % 34
  s1 | % 35
  s1 | % 36
  s1 | % 37
  s1 | % 38
  s1 | % 39
  s1 | % 40
  s1 | % 41
  s1 | % 42
  s1 | % 43
  s1 | % 44
  s1 | % 45
  s1 | % 46
  s1 | % 47
  s1 | % 48
  s1 | % 49
  s1 | % 50
  s1 | % 51
  s1 | % 52
  s1 | % 53
  s1 | % 54
  s1 | % 55
  s1 | % 56
  s1 \bar "|." % 57
}
