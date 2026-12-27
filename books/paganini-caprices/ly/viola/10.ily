\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。PDF 第 37–39 页。

"viola-10" = \absolute {
  \clef alto \key ees \major \numericTimeSignature \time 6/8
  \tempo "Vivace"
  \grace { <c g ees' c''>32( d''32 } ees''8)\f^\markup \italic "martellato"  d''16\staccato( c''\staccato bes'\staccato aes'\staccato g'\staccato f'\staccato ees'\staccato d'\staccato c'\staccato b\staccato) | % 1
  c'8 c16\staccato( d\staccato ees\staccato f^1\staccato) g\trill( fis g) f!^3\staccato( ees\staccato d\staccato) | % 2
  \grace { <c g ees' c''>32( d''32 } ees''8) d''16\staccato( c''\staccato bes'\staccato aes'\staccato g'\staccato f'\staccato ees'\staccato d'\staccato c'\staccato b\staccato) | % 3
  c'8 c16\staccato( d\staccato ees\staccato f^1\staccato) g\trill( fis g) f!^3\staccato( ees\staccato d\staccato) | % 4
  \grace { c16( } c'16\trill)( b! c') bes!\staccato( aes\staccato g\staccato) \grace { f16^1( } f'16^3\trill)( e'! f') ees'!\staccato( d'\staccato c') | % 5
  \grace { bes16^1( } bes'16^3\trill)( a'! bes') aes'!\staccato( g'\staccato f'\staccato) \grace { ees'16^1( } ees''16^3\trill)( d'' ees'') d''\staccato( des''^2\staccato c''^1) | % 6
  b'!16\staccato b!^2 bes'!^1 bes! a'!^4 a! aes'! aes! g' g fis'^4 fis | % 7
  g16_2\trill\downbow( fis g) b!^4\staccato(\=1( d'^2\staccato f'^4\staccato\=1) g^2\staccato aes\staccato g\staccato f!^3\staccato ees\staccato d\staccato) | % 8
  \grace { <c g ees' c''>32( d''32 } ees''8) d''16\staccato( c''\staccato bes'\staccato aes'\staccato g'\staccato f'\staccato ees'\staccato d'\staccato c'\staccato b\staccato) | % 9
  c'8 c16\staccato( d\staccato ees\staccato f^1\staccato) g\trill( fis g) f!^3\staccato( ees\staccato d\staccato) | % 10
  \grace { <c g ees' c''>32( d''32 } ees''8) d''16\staccato( c''\staccato bes'\staccato aes'\staccato g'\staccato f'\staccato ees'\staccato d'\staccato c'\staccato b\staccato) | % 11
  c'8 c16\staccato( d\staccato ees\staccato f^1\staccato) g\trill( fis g) f!^3\staccato( ees\staccato d\staccato) | % 12
  \grace { c16( } c'16\trill)( b! c') bes!^2\staccato( aes\staccato g\staccato) \grace { f16^1( } f'16^3\trill)( e'! f') ees'!^4\staccato( d'\staccato c') | % 13
  \grace { bes16^1( } bes'16^3\trill)( a'! bes') aes'!^4\staccato( g'\staccato f'\staccato) \grace { ees'16^1( } ees''16^3\trill)( d'' ees'') d''\staccato( des''^2\staccato c''^1) | % 14
  b'!16^1\staccato b!^2 bes'!^1 bes! a'!^4 a! aes'! aes! g' g fis'^4 fis | % 15
  f'!16_2 f!_3 e'!_1 e!_2 ees'!_1 ees!_2 d'^4 d^1 aes''^4\staccato\downbow f''^3\staccato\upbow( d''\staccato aes^3\staccato) | % 16
  g8\trill( aes16^1) f''^4\staccato( d''^3\staccato aes\staccato) g8^2\trill( aes16) f''^3\staccato( d''\staccato aes\staccato) | % 17
  g8^2\trill( bes16^2) des''^3\staccato( c''^2\staccato aes^1\staccato) a!8^2\trill( c'16^2) ees''^3\staccato( d''!^2\staccato bes^1\staccato) | % 18
  b!8^2\trill( d'16^2) f''^3\staccato( ees''^2\staccato c'^1\staccato) d'8^2\trill( f'16^2) aes''^3\staccato( f''^2\staccato ees'^1\staccato) | % 19
  a!16^1 ees''^3 c'^1 ges''^3 ees'^1 a''!^3 \clef treble ges'^1 c'''^3 a'!^1 ees'''^3 c''^1 ges'''! | % 20
  \clef alto bes8^2\trill( bes'16^4) g\staccato( aes\staccato f\staccato) ees\trill( d ees) ees''\staccato( d''\staccato des''\staccato) | % 21
  c''16\trill( b'! c'') aes'\staccato( g'\staccato ges'\staccato) f'\trill( e'! f') d''\staccato( c''\staccato ces''\staccato) | % 22
  bes'16\trill( a'! bes') g'\staccato( fis'\staccato f'!\staccato) ees'\trill( d' ees') d'\staccato( des'\staccato b!) | % 23
  c'16 ees''\staccato( c''\staccato a'!\staccato ges'\staccato ees'\staccato) bes^2 bes'^4 aes^1 aes'!^3 f^3 f'^2 | % 24
  ees16\trill( d ees) ces''^4\staccato( bes'^3\staccato d\staccato) ees\trill( d ees) \clef treble ces'''^4\staccato( bes''^3\staccato \clef alto d\staccato) | % 25
  ees16\trill( d ees) ces''^4\staccato( bes'^3\staccato d\staccato) ees\trill( d ees) ces'^3\staccato( bes^2\staccato d\staccato) | % 26
  ees16\trill( d ees8) r r4. \bar ":|." % 27
  \clef treble des''16^3\trill\f( c'' des'') bes''^4\staccato( g''^2\staccato des''^3\staccato \clef alto bes'^1\staccato g'\staccato ees'^1\staccato des'^4\staccato bes^2\staccato g^0\staccato) | % 28
  \clef treble c''16^2\trill( b'! c'') c'''^4\staccato( aes''^3\staccato ees''^2\staccato \clef alto c''^4\staccato aes'\staccato ees'\staccato c'\staccato aes^3\staccato ees^1\staccato) | % 29
  \clef treble bes'16^3\trill( aes' bes') g''^4\staccato( e''!\staccato bes'^3\staccato \clef alto g'^1\staccato e'!\staccato c'^1\staccato bes^4\staccato g^2\staccato e!^1\staccato) | % 30
  aes'16^2\trill( g' aes') aes''^4\staccato( f''^3\staccato c''^4\staccato aes'^2\staccato f'^4\staccato c'\staccato aes\staccato f^1\staccato c^0\staccato) | % 31
  des16\trill( c des) aes'\staccato( f'\staccato des''\staccato) ees\trill( d! ees) ges'\staccato( ees'\staccato ges''^4\staccato) | % 32
  c16\staccato ees''^1\staccato( c''\staccato aes'\staccato ges'\staccato ees'\staccato) c'^1( des'^1 f''^4_"D") ees'^1\staccato( des'^4\staccato_"G" c'\staccato) | % 33
  bes16\trill( a! bes) \clef treble f''^4\staccato_"D"( des''^2\staccato bes''^3\staccato) \clef alto c'^2\trill_"C"( b! c') \clef treble ges''^4\staccato( ees''^2\staccato c'''^3\staccato) | % 34
  \clef alto a!16^1\staccato_"C" c''^2\staccato_"D"( a'!\staccato ges'\staccato ees'\staccato c'\staccato) a!^1( bes^1 des''^4^"G") ces'^2\staccato_"C"( bes^2\staccato aes!\staccato) | % 35
  <ges^1 des'^1 bes'^2 bes''^4>8 aes''16^4\staccato( ges''\staccato f''^2\staccato ees''\staccato des''\staccato ces'^4\staccato_"C" aes^3\staccato ges\staccato f^2\staccato ees\staccato) | % 36
  <d!^1 ces'^2 aes'^3 f''^4>8 d''!16^1\staccato( ces''\staccato bes'\staccato aes'\staccato ges'\staccato bes_4\staccato_"C" aes\staccato ges\staccato f_2\staccato ees\staccato) | % 37
  <ces' ges' ees''>8 des''16\staccato( ces''\staccato bes'\staccato aes'\staccato) <bes g'! fes''^3>8 ees''16^2\staccato( des''\staccato ces''\staccato bes'\staccato) | % 38
  <aes!_2 ees' ces''^3>8 bes'16^2\staccato( aes'\staccato ges'\staccato fes'\staccato) <fis_1 dis' cis''^4>8 b'!16\staccato( a'!\staccato gis'^3\staccato fis'\staccato) | % 39
  <e!^1 b!^1 gis'^2 gis''^4>8 fis''16^4\staccato( e''!^3\staccato dis''^2\staccato cis''\staccato b'!\staccato a'!\staccato gis'!\staccato fis'\staccato e'!\staccato dis'^1\staccato) | % 40
  <cis gis e'! e''!>8 dis''16\staccato( cis''\staccato b'!\staccato a'!\staccato gis'\staccato fis'\staccato e'\staccato d'!^0\staccato cis'^1\staccato b!^3\staccato_"C") \bar "||" % 41
  \key a \major a16^2\trill\p_"C"( gis a) \clef treble e''^4\staccato_"D"( cis''^2\staccato a''^3\staccato) \clef alto b^2\trill_"C"( ais b) d''^3\staccato_"D"( b'^1\staccato gis''^2\staccato) | % 42
  b16^1\staccato_"C" d''^4\staccato_"D"( b'^2\staccato gis'^4\staccato d'^1\staccato b^3\staccato) gis^1( a^1 cis''^4_"G") b^2\staccato_"C"( a^1\staccato gis^1\staccato) | % 43
  fis16^1\trill( eis^1 fis^1) cis''^4\staccato_"D"( a'\staccato fis''\staccato) gis^2\trill_"C"( fisis^1 gis^1) d''^4\staccato_"A"( b'^2\staccato gis''^3\staccato) | % 44
  eis16_1\staccato gis'_2\staccato( eis'_4\staccato d'_3\staccato b_1\staccato gis_3\staccato) eis_1( fis_1 a'_4^"G") g!_2\staccato( fis_1\staccato e!_2\staccato) | % 45
  <d^1 a^1 fis'^2 fis''^4>8\f e''16^4\staccato( d''\staccato cis''\staccato b'\staccato a'\staccato g'!\staccato e'\staccato d'\staccato cis'\staccato b\staccato) | % 46
  <ais^1 g'!^2 g''!^4>8 fis''16^4\staccato( e''^3\staccato d''^2\staccato cis''^2\staccato b'^1\staccato fis'^2\staccato e'\staccato d'^0\staccato cis'^1\staccato b^4\staccato) | % 47
  <g!_2 d' b'>8 a'16\staccato( g'!\staccato fis'\staccato e'\staccato) <fis dis' c''!>8 b'16\staccato( a'\staccato g'!\staccato fis'\staccato) | % 48
  <e b g'!>8 f'!16_4\staccato( e'\staccato d'\staccato c'!\staccato) <d b a'>8 g'!16\staccato( f'!\staccato e'\staccato d'\staccato) \bar "||" % 49
  \key c \major c'16\trill\p( b c') g'\staccato( e'\staccato c'\staccato) bes\trill( a bes) g'\staccato( e'\staccato bes\staccato) | % 50
  a16\trill( g a) f'\staccato( e'\staccato c'\staccato) aes\trill( g aes) fis'\staccato( c'\staccato aes\staccato) | % 51
  g16_2\trill( fis g) g'_4\staccato( d'_2\staccato g_2\staccato) fis!_2\trill( eis f!) a'_3\staccato( c'_1\staccato f_2\staccato) | % 52
  f!16^1\staccato b'!^3\staccato( aes'^2\staccato f^3\staccato d^1\staccato d''^3\staccato b'\staccato aes^3\staccato f\staccato f''_3\staccato d''\staccato b!^4\staccato) | % 53
  aes16^3\staccato aes''^4\staccato_\markup \italic "cresc."( f''^2\staccato d''^1\staccato b'!^1\staccato aes'\staccato f'\staccato d'\staccato b!\staccato aes\staccato f\staccato d\staccato) \bar "||" % 54
  \key ees \major \grace { <c g ees' c''>32( d''32 } ees''8)\f d''16\staccato( c''\staccato bes'\staccato aes'\staccato g'\staccato f'\staccato ees'\staccato d'\staccato c'\staccato b\staccato) | % 55
  c'8\staccato c16\staccato( d\staccato ees\staccato f^1\staccato) g\trill( fis g) f!^3\staccato( ees\staccato d\staccato) | % 56
  \grace { <c g ees' c''>32( d''32 } ees''8) d''16\staccato( c''\staccato bes'\staccato aes'\staccato g'\staccato f'\staccato ees'\staccato d'\staccato c'\staccato b\staccato) | % 57
  c'8\staccato c16\staccato( d\staccato ees\staccato f^1\staccato) g\trill( fis g) f!^3\staccato( ees\staccato d\staccato) | % 58
  \grace { c16( } c'16^2\trill)( b! c') bes!^4\staccato( aes\staccato g\staccato) \grace { f16^1( } f'16^3\trill)( e'! f') ees'!^4\staccato( d'\staccato c'\staccato) | % 59
  \grace { bes16^1( } bes'16^3\trill)( a'! bes') aes'!^4\staccato( g'\staccato f'\staccato) \grace { ees'16^1( } ees''16^3\trill)( d'' ees'') d''\staccato( des''\staccato c''\staccato) | % 60
  b'!16^1\staccato b!\staccato bes'!\staccato bes!\staccato a'!^4\staccato a!\staccato aes'!\staccato aes!\staccato g'\staccato g\staccato fis'^4\staccato fis\staccato | % 61
  f'!16\staccato f!\staccato e'!\staccato e!\staccato ees'!\staccato ees!\staccato d'^4\staccato d\staccato aes''^3\staccato\downbow f''^1\staccato\upbow_\markup \italic "restez"( d''^3\staccato b'!^1\staccato) | % 62
  c''8^2\trill( d''16^3) aes''_3\staccato( g''_2\staccato b'!_1\staccato) c''8\trill( d''16) aes''_2\staccato( g''_2\staccato bes'!_1\staccato) | % 63
  aes'8^2\trill( bes'16) f''\staccato( ees''\staccato g'\staccato) f'8^2\trill( g'16) d''\staccato( c''\staccato ees'\staccato) | % 64
  des'8^2( f'16^4) aes'\staccato( des''^1\staccato_"D" \clef treble f''\staccato aes''\staccato des'''^1\staccato f'''\staccato aes'''\staccato f'''\staccato des'''^1\staccato) | % 65
  \clef alto c'8^2( ees'16) fis'\staccato( a'!^1\staccato c''\staccato ees''^4\staccato \clef treble fis''^2\staccato a''!^1\staccato c'''^3\staccato ees'''^4\staccato fis''^3\staccato_"D") | % 66
  \clef alto g16^0 g''^4\staccato_"A"( fis''^3\staccato f''!^3\staccato e''!^2\staccato ees''!^2_1\staccato d''_3\staccato c''^2\staccato b'!\staccato g'\staccato f'\staccato d'^0\staccato) | % 67
  c'16^3\trill\p( b! c') b^3\staccato( bes!^2\staccato a!^1\staccato) aes!\trill( g aes) g^4\staccato( f\staccato ees\staccato) | % 68
  d16\trill( c d) ees^1\staccato( f\staccato fis^3\staccato) g^2\trill( fis g) fis!^3\staccato( f!^3\staccato d\staccato) | % 69
  \grace { <c g>16( } c''16^2\trill_"D"_\markup \italic "cresc.")( b'! c'') b'^3\staccato( bes'!^2\staccato a'!^1\staccato) aes'!^2\trill( g' aes') g'^3\staccato( f'\staccato ees'\staccato) | % 70
  d'16^2\trill( cis' d') ees'^1\staccato_"D"( f'\staccato fis'\staccato) g'^2\trill( fis' g') fis'\staccato( f'!^1\staccato d'^0\staccato) | % 71
  <c g ees' c''>16\trill\f( b'! c'') <g g' ees''>\staccato( <g f' d''>\staccato <g d' b'>\staccato) c'^2\trill( b! c') g^4\staccato( f\staccato d\staccato) | % 72
  <c g ees' c''>16\trill( b'! c'') <g g' ees''>\staccato( <g f' d''>\staccato <g d' b'>\staccato) c'^2\trill( b! c') g^4\staccato( f\staccato d\staccato) | % 73
  <c g ees' c''>16\trill( b'! c'') <g g' ees''>\staccato( <g f' d''>\staccato <g d' b'>\staccato) <c g ees' c''>\trill( b' c'') <g g' ees''>\staccato\tenuto\upbow <g f' d''>\staccato\tenuto\downbow <g d' b'>\staccato\tenuto\upbow | % 74
  <c g ees' c''>4. r \bar "|." % 75
}
