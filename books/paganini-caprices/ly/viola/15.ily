\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。PDF 第 48–49 页。

"viola-15" = \absolute {
  \clef alto \key a \minor \numericTimeSignature \time 6/8 \partial 4
  \tempo "Presto"
  <a a'>8\staccato\tenuto\upbow\p( <b b'>\staccato\tenuto) | % 0
  <c' c''>8.\staccato\tenuto( <e' e''>16\staccato\tenuto) <d' d''>8\staccato\tenuto\upbow <c' c''>\staccato\tenuto\downbow <gis gis'>\staccato\tenuto( <a a'>\staccato\tenuto | % 1
  <b b'>8\staccato\tenuto) <dis dis'>[\downbow\f( <e e'>]) r <b b'>[\staccato\tenuto\p( <c' c''>]\staccato\tenuto) | % 2
  <d' d''>8.\staccato\tenuto( <f' f''>16\staccato\tenuto) <e' e''>8\staccato\tenuto <d' d''>\staccato\tenuto <ais ais'>\staccato\tenuto( <b b'>\staccato\tenuto | % 3
  <e' e''>8\staccato\tenuto) <gis gis'>[\downbow\f( <a a'>]) r <a' a''>[\staccato\tenuto\p( <g'! g''!>]\staccato\tenuto) | % 4
  <f' f''>8.\staccato\tenuto( <cis' cis''>16\staccato\tenuto\f) <d' d''>8 <b b'> <g' g''>\staccato\tenuto\p( <f' f''>\staccato\tenuto) | % 5
  <e' e''>8.\staccato\tenuto( <b b'>16\staccato\tenuto\f) <c' c''>8 <a a'> <f' f''>\staccato\tenuto( <e' e''>\staccato\tenuto) | % 6
  <dis' dis''>8.\staccato\tenuto_\markup \italic "decresc."( <c' c''>16\staccato\tenuto) <b b'>8\staccato\tenuto <a a'>\staccato\tenuto <f f'>\staccato\tenuto( <dis dis'!>\staccato\tenuto | % 7
  <e e'>8) <dis' dis''>[\downbow\f( <e' e''>]) \clef treble r a'32[^1\downbow\p( c''^4 e''^2) a'']^4\staccato b'32[^1( d'' gis''^2) b'']^4\staccato | % 8
  c''32[^1( e'' a''^2) c'''^4\staccato] e''32[^1( a''^4 c'''^2) e'''^4\staccato] d''32[^1( gis''^4 b''^2) d'''^4\staccato] c''32[^1( e'' a''^2) c'''^4\staccato] gis'32[^1( b' e''^2) gis''^4\staccato] a'32[^1( c''^3 e''^1) a''^4\staccato] | % 9
  b'32[^1( e''^4 gis''^2) b''^4] <dis' dis''>8\downbow\f( <e' e''>) r b'32[^1\p( e''^4 gis''!^2) b''^4\staccato] c''32[^1( e'' a''^2) c'''^4\staccato] | % 10
  d''32[^1( f'' b''^2) d'''^4\staccato] f''32[^1( b''^4 d'''^2) f'''^4\staccato] e''32[^1( a''^4 c'''^2) e'''^4\staccato] d''32[^1( f'' b''^2) d'''^4\staccato] ais'32[^1( cis'' f'') ais''^4\staccato] b'32[^1( d'' gis''^2) b''^4\staccato] | % 11
  e''32[^1( a''^4 c'''^2) e'''^4\staccato] <gis' gis''>8\downbow\f( <a' a''>) r a''32[^1\p( c'''^3 e''') a'''^4\staccato] g''!32[^1( cis'''^4 e'''^2) g'''^4\staccato] | % 12
  f''32[^1( a'' d'''^2) f'''^4\staccato] cis''32[^1\f( e'' a''^2) cis'''^4\staccato] d''32[^1( f''^3 a''^1) d'''^4\staccato] b'32[^1( d'' g''^2) b''^4\staccato] g''32[^1\p( b''^3 d'''^1) g'''^4\staccato] f''32[^1( b''^4 d'''^2) f'''^4\staccato] | % 13
  e''32[^1( g'' c'''^2) e'''^4\staccato] b'32[^1( d'' g''^2) b''^4\staccato] c''32[^1( e'' g''^2) c'''^4\staccato] a'32[^1( c'' f''^2) a''^4\staccato] f''32[^1( a''^3 c'''^1) f'''^4\staccato] e''32[^1( a''^4 c'''^2) e'''^4\staccato] | % 14
  d''32[^1( f'' b''^2) d'''^4\staccato] \clef alto d32[( f a) d'^4\staccato] dis32[^2( fis^4 a^1) c'\staccato] e32[^2( a^1 c'^3) e'^1\staccato] \clef treble e''32[^4( a''^1 c'''^3) e'''^4\staccato] \clef alto e32[_1( gis^3 b^1) e'^4\staccato] | % 15
  \clef treble a'32[^0( e'''^4 c'''^3) a'']^1\staccato e''32[^1( a'' e'') c'']\staccato a'32[^0( e''^4 c'') a']\staccato( e'8\staccato) <dis'' dis'''>[\downbow( <e'' e'''>]) | % 16
  g'32[^1\downbow d'''( b'' fis'']\staccato) g''32[^1( d'''^1 b''^3) e''']^4\staccato e''32[^1( c'''^4 gis''^1) a'']\staccato^2( e'''8\staccato^0) \clef alto <dis dis'>[\downbow( <e e'>]) | % 17
  <a e' a'>8\downbow <a e' c''>\downbow <a e' e''>\downbow <a e' a'>4\downbow r8_\markup \italic "Fine" \bar "|." % 18
  <c g e' c''^2>8[~ c''16 e''32\staccato^4( d''\staccato c''\staccato b'\staccato a'\staccato g'\staccato] f'\staccato[ e'\staccato d'\staccato c'\staccato b\staccato a\staccato g\staccato f\staccato e\staccato g\staccato f\staccato d\staccato)] | % 19
  c32[( c'^1) d'\staccato e'\staccato] f'[ g' a' b'] c''[ g' e''^3 c''] g''[ \clef treble e'' c''' g''] e'''^3[ c''' g'''^3 e'''^1] c''''16\noBeam^3 \clef alto c\noBeam( | % 20
  <g b'^1 g''^2>8.[) \clef treble b''32\staccato^4( a''\staccato g''\staccato fis''\staccato e''\staccato^2 d''\staccato] c''\staccato^4[ b'\staccato a'\staccato g'\staccato \clef alto fis'\staccato^2 e'\staccato d'\staccato c'\staccato b\staccato d'\staccato^4 c'\staccato a\staccato)] | % 21
  g16[ a32 b] c'[ d' e' fis'] g'[ d'^0 b'^3 g'] d''[ b' g'' \clef treble d''] b''^3[ g''^1 d'''^3 b''^1] g'''16\noBeam^3 \clef alto g\noBeam( | % 22
  <e' c''>16) e32\staccato[( f\staccato g\staccato e\staccato f\staccato d\staccato] c16\staccato) \clef treble <e''^4 g''^2>\staccato\tenuto[( <d'' f''>\staccato\tenuto)] \clef alto b32\staccato_2[( c'\staccato d'\staccato b\staccato c'\staccato a\staccato_2] g16\noBeam\staccato) \clef treble <d''^4 f''^2>\noBeam\staccato\tenuto( | % 23
  <c'' e''>16) \clef alto e32\staccato_2[( f\staccato g\staccato e\staccato f\staccato d\staccato] c16\staccato) \clef treble <c''^4 e''^2>\staccato\tenuto[( <a' fis''>\staccato\tenuto)] \clef alto fis32\staccato_2[( g\staccato a\staccato fis\staccato g\staccato e\staccato_2] d16\noBeam\staccato_1) \clef treble <d'' a''>\noBeam | % 24
  <d'' b''>16\upbow[( \clef alto g)] \clef treble <c''^2 a''^3>[ \clef alto dis] <b'^3 g''^4>[ e^1] c[ <c''^4 e''^2>] dis![ <b' d''>] dis[ <a' fis''>] | % 25
  <g g'^1 b''^4>16[ \clef treble g''32^4_3 d''^1] b'^3[ d''^4 g' b'] \clef alto d'^0[ g'^3 b d'] g8 r r | % 26
  <g_0 f'^1 d''^2>8.[ f''32\staccato( e''\staccato_4 d''\staccato c''\staccato b'\staccato a'\staccato] fis'\staccato[ g'\staccato a'\staccato g'\staccato] f'!\staccato[ cis'\staccato d'\staccato ais\staccato] b\staccato[ fis\staccato g\staccato f!\staccato)] | % 27
  e16[ g32^4 e c' g e'^3 c'^1 g'^1 e' c'' g'] e''^3[ c''^1 \clef treble g''^1 e'' c'''^4 g''^1 e'''^4 c'''^2 g''^4 e'' c''\staccato( \clef alto g'\staccato)] | % 28
  <g_0 f'^1 d''^2>8.[ f''32\staccato( e''\staccato_4 d''\staccato c''\staccato b'\staccato a'\staccato] fis'\staccato[ g'\staccato a'\staccato g'\staccato] f'!\staccato[ cis'\staccato d'\staccato ais\staccato] b\staccato[ fis\staccato g\staccato f!\staccato)] | % 29
  e16[ g32^4 e c' g e'^3 c'^1 g'^1 e' c'' g'] e''^3[ c''^1 \clef treble g''^1 e'' c'''^4 g''^1 e'''^4 c'''^2 g''^4 e'' c''\staccato( \clef alto g'\staccato)] | % 30
  <a' f''>16 a32\staccato_2[( b c'\staccato a\staccato b\staccato g\staccato_2] f16\staccato) <a'^2 f''^3>\staccato[ <b' d''>\staccato] b32\staccato_2[( c'\staccato d'\staccato b\staccato c'\staccato a\staccato_2] g16\noBeam\staccato) \clef treble <b'_2 g''^3>\noBeam\staccato( | % 31
  <c'' e''>16\staccato) \clef alto c'32\staccato^2[( d'\staccato e'\staccato c'\staccato d'\staccato b\staccato^2] a16\staccato) \clef treble <c'' a''>\staccato[( <d'' f''>\staccato)] \clef alto d'32\staccato^2[( e'\staccato f'\staccato d'\staccato e'\staccato c'\staccato^2] b16\noBeam\staccato) \clef treble <d''_2 b''^3>\noBeam\downbow | % 32
  <e''^2 c'''^3>16\staccato\upbow[( \clef alto c'\staccato^1)] \clef treble <c''^2 a''^3>\staccato[ \clef alto a\staccato^1] <a'^2 f''^3>\staccato[ f\staccato^1] <f'^2 d''^3>\staccato[ d\staccato^1] <d' b'>\staccato[ g\staccato] <b' g''>\staccato[ b\staccato^4] | % 33
  c8 \clef treble <fis' fis''>\downbow\f[( <g' g''>\staccato)] \clef alto g16\upbow^0\p[( \clef treble <f''!^2 b''^3>\staccato)] <f'' d'''>\staccato\downbow[ \clef alto g\staccato^0] \clef treble <d'' b''>\staccato[ \clef alto g\staccato^0\upbow] | % 34
  c8\upbow \clef treble <fis' fis''>\downbow\f[( <g' g''>)] \clef alto g16\upbow\p[( <f'! b'>\staccato) <f' d''>\staccato\downbow g\staccato <d' b'>\staccato g\staccato\upbow] | % 35
  \barLength 2/4 c8\noBeam\staccato\upbow_\markup \italic "D.C. al Fine" <b b'>\noBeam\downbow( <c' c''>\noBeam) c \bar "||" % 36
}
