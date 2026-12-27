\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 51-52 页。

"viola-28" = \absolute {
  \clef alto \key a \minor \numericTimeSignature \time 4/4 \partial 32
  \tempo "Grave"
  \voiceOne
  \oneVoice e''32^2\upbow_\markup \italic "ffz" | % 0
  e''4.\tenuto r16. a'32^0 f''4~^3 f''16[ f''32\staccato( e'']\staccato d''[\staccato c''\staccato b'\staccato a']\staccato | % 1
  gis'4\staccato) b''^4 \slashedGrace { e8(_1 } \afterGrace f2^\trillNatural { e16 g! f) } | % 2
  e4~ e16[ e32\staccato( gis]\staccato b[\staccato e'\staccato gis'\staccato b']\staccato e''4\staccato \afterGrace d''4\trill { c''32 e'' d'') } | % 3
  c''4~\trill( c''32[ b'^1 c'' d''] e''[ c'' d'' b']) a'4^0 r8 r16. a'32\mf^4\upbow | % 4
  a'4~( a'32[ \hold "3" gis'\startTextSpan b'^4 gis'] e'[\stopTextSpan f' d' b]^3) gis4_1 r8 r16. b'32^3\upbow | % 5
  b'4~( b'32[ a' c'' a'] gis'[ a' e' c']) a4 r8 r16. c''32^2\upbow | % 6
  c''4\<(\=1( b'8.) fis'16\=1)\staccato \afterGrace a'2\trill^2( { gis'32 a' b' c'' b' a') } | % 7
  gis'4~\! gis'16[ e'32\f gis'] b'[ e'' \clef treble gis''^1 b'']^3 e'''2^4 | % 8
  \clef alto c4~ c16[ c32\staccato( e]\staccato g![\staccato c'\staccato_1 e'\staccato g']\staccato c''4 e'8[^1 a']) | % 9
  \slashedGrace { g'8( } \afterGrace fis'2 { e'16 fis') } g'4( gis'8 a'^4) | % 10
  \slashedGrace { c'8( } \afterGrace b4_\accent { a32 b d' c' b) } \slashedGrace { b8( } \afterGrace a4_\accent { g!32 a c' b a) } \slashedGrace { a8(^3 } \afterGrace g4_\accent { fis32 g b a g) } \slashedGrace { g8(^3 } \afterGrace f4_\accent { e32 f a g f) } | % 11
  \slashedGrace { f8^3 } e4~_\accent( e32[ d f e] g[_4 f e d]) c4 r8 r16. c''32\upbow | % 12
  c''4~( c''32[ b' d'' b'] g'[ aes' f' d']) b4 r8 r16. d''32\upbow | % 13
  d''4~( d''32[ c'' e'' c''] b'[ c'' g' e']) c'4 r8 r16. e''32\upbow | % 14
  e''8[( a'] e''8.[ d''16]) \slashedGrace { d''8( } \afterGrace c''2)\trill( { b'32 d'' c'') } | % 15
  b'4~\trill( b'32[ a' b' c''] d''[ b' c''\> a']) g'2 | % 16
  \voiceOne a4\p\<( bes8. a16) a4( d') | % 17
  d'4\>( \afterGrace cis'4\trill { b!16 cis') } <d d'>2 | % 18
  g4\!( aes8.\< g16) g4( c') | % 19
  c'4\!( \afterGrace b4\>\trill { a16 b) } <c c'>2 | % 20
  \oneVoice bes'4~\f^4( bes'32[ g'^3 e' c'] des'[ bes g f]) e4( \clef treble bes''^4) | % 21
  \hold "3" a''4(\startTextSpan c'''32[^4 a''\stopTextSpan f'' c''] \clef alto a'[^0 f'^2 c' a]) f2 | % 22
  c''4~( c''32[ a'^0 fis'^3 d'] ees'[ c' a g]) fis4_1( \clef treble c'''^4) | % 23
  \hold "3" b''!4(\startTextSpan d'''32[^4 b''\stopTextSpan g'' d'']^1 \clef alto b'[ g' d'^0 b]) g2 | % 24
  d''4~( d''32[ b'! gis'^4 e'] f'[ d' b^3 a]) gis4_1( \clef treble d'''^4) | % 25
  \clef alto a4_1( \clef treble c'''^4) \clef alto e4_2( b''^4) | % 26
  f4_1( a''2\flageolet^4) g''16^4( f'' e'' dis'') | % 27
  e''8\p( e'16^1 e'' f' d'' d' f''^4) gis'^3( b' a'^0_\fing "(4)" c'' d' b' f' a'^4_0) | % 28
  gis'16( b' e' e'' f' d'' d' f'')^4 gis'(^3 b' a' c'' d' b' f' a') | % 29
  gis'16( b' e' e'' d' f''^3 g'!^1 b') \hold "1" c'(\startTextSpan e''^4 f'\stopTextSpan^1 a' \hold "1" b\startTextSpan d''\flageolet^4 e'\stopTextSpan^1 gis') | % 30
  a'16( e'' c'' a' d'^0 f''^3 g'!^1 b') \hold "1" c'(\startTextSpan e''^4\stopTextSpan f'^1 a' \hold "1" b\startTextSpan d''\flageolet^4\stopTextSpan e'^1 gis') | % 31
  a'16( e'' c'' a' g! bes'^3 cis' e') \hold "1" f(\startTextSpan a'^4\stopTextSpan bes^1 d' \holdAbove "1" e\startTextSpan g'_4 _\flageolet\stopTextSpan a_1 cis'!) | % 32
  d'16( a' f' d' g bes'^3 cis'^1 e') \hold "1" f(\startTextSpan a'^4\stopTextSpan bes^1 d' \holdAbove "1" e\startTextSpan g'_4 _\flageolet\stopTextSpan a_1 cis'!) | % 33
  d16( f a d'_0 f' d'^0 a'^4 f') d''( a'^0 f''^3 \hold "1" d''\startTextSpan a''^4 f'' d''\stopTextSpan a')^0_\fing "(2)" | % 34
  gis'16(^1 b''!^4 d''^1 e'' f'' d'' b' gis') a'(^0 c'''_4 a'^0 b'^1 c'' a' fis'^3 dis')^1 | % 35
  e'16^1( dis'' e'' b' gis' e') b gis^4 e4 r8 r16. e''32\ff^2\upbow | % 36
  e''4. r16. a'32^0 f''!4~^3 f''16[ f''32\staccato( e'']\staccato d''[\staccato c''\staccato b'\staccato a']\staccato | % 37
  gis'4\staccato) b''^4 \slashedGrace { e8(_1 } \afterGrace f2\trill { e32 g! f) } | % 38
  e4~ e16[ e32\staccato( gis]\staccato b[\staccato e'\staccato gis'\staccato b']\staccato e''4\staccato \afterGrace d''4\trill { c''32 e'' d'') } | % 39
  c''4~\trill( c''32[ b'^1 c'' d''] e''[ c'' d'' b']) a'2^4 | % 40
  bes'4~^4( bes'32[\> g'!^3 e' cis']^4 a[ bes g_0 e]_3 cis8[)\! bes'']^4( a''[ g'']) | % 41
  g''4.\trill( \tuplet 3/2 8 { f''16 g'' a'') } f''2 | % 42
  c''4~^2( c''32[ a'^0 fis'\> dis']^1 b[ c' a fis] dis8[)\! \clef treble c''']^4( b''[ a'']) | % 43
  a''4.\trill( \tuplet 3/2 8 { gis''16 a'' b'') } gis''2 | % 44
  \voiceOne \clef alto e'4\p\<( f'8. e'16) e'4( a') | % 45
  a'4\>( \afterGrace gis'4\trill { fis'16 gis') } <a a'>2 | % 46
  a'4\<( bes'8. a'16) a'4( d'') | % 47
  d''4\>( \afterGrace cis''4\trill { b'!16 cis'') } <d' d''>2 | % 48
  \oneVoice f''4~\f^4( f''32[ d''^3 b' gis']^4 e'[ f' d' b]^3) gis4_1( \clef treble d'''^4) | % 49
  c'''4.( b''8) a''2 | % 50
  \clef alto \tuplet 3/2 4 { d8( f a bes d'^2 f') } <e a^1>4( c'8. b16) | % 51
  a8( c16_4 \holdAbove "4" e'\startTextSpan d e'\stopTextSpan d'_3 c')_2 b(_2 d' d d' e d' c' b) | % 52
  a8( c'16^1 \hold "4" e''\startTextSpan d' e''\stopTextSpan d''^3 c'')^2 b'(^2 d'' d' d'' e' d'' c'' b') | % 53
  a'16( c'' e'' f'' \hold "1" gis'^1\startTextSpan b''^4\stopTextSpan dis'' e'') g'!(^1 bes' cis''^1 e'' \hold "1" fis'\startTextSpan a''^4\stopTextSpan cis''^2 d'') | % 54
  f'!16(^2 gis'^4 b'^1 d'' e' c''! gis' a')^4 d'(^0 f'^1 gis'^3 b'^4 c'^1 e'^3 gis'^2 a')^3 | % 55
  d16( f a bes \hold "4" c\startTextSpan ees'_4 g!_0\stopTextSpan a) bes( d' a bes c ees'_4 g_0 a) | % 56
  bes16( d' a d' gis_1 b_3 e'_2 d')_0 c'(^3 e' b e' a e' a' g'!) | % 57
  f'16( cis' d' a bes^1_\fing "(2" f'^4_3 d'^3 bes)^1_3 a4(^1_\fing "2)" c'8. b16) | % 58
  a16( c' c e' d e' d'_3 c')_2 b(_2 d' d d' e d' c' b) | % 59
  a16( c' e c' f c' dis c') e( gis a c' e' d'! b^\fing "(2)" c') | % 60
  a16(_1 c' c \holdAbove "4" e'\startTextSpan d e'\stopTextSpan d'_3 c')_2 b(_2 d' d d' e d' c' b) | % 61
  a16( c' e c' f c' dis c') e(_1 gis a c' e' d'! b_2 c') | % 62
  a16(^1\< c' e' gis' a'^1 c''^3 e'' gis'') a''2\f \bar "|." % 63
}

"viola-28-lower" = \absolute {
  \key a \minor \numericTimeSignature \time 4/4 \partial 32
  \voiceTwo
  s32 | % 0
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
  s1 | % 15
  s1 | % 16
  g2 f | % 17
  e2 s2 | % 18
  f2 e | % 19
  d2 s2 | % 20
  s1 | % 21
  s1 | % 22
  s1 | % 23
  s1 | % 24
  s1 | % 25
  s1 | % 26
  s1 | % 27
  s1 | % 28
  s1 | % 29
  s1 | % 30
  s1 | % 31
  s1 | % 32
  s1 | % 33
  s1 | % 34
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
  d'2 c' | % 45
  b2 s2 | % 46
  g'!2 f' | % 47
  e'2 s2 | % 48
  s1 | % 49
  s1 | % 50
  s1 | % 51
  s1 | % 52
  s1 | % 53
  s1 | % 54
  s1 | % 55
  s1 | % 56
  s1 | % 57
  s1 | % 58
  s1 | % 59
  s1 | % 60
  s1 | % 61
  s1 | % 62
  s1 \bar "|." % 63
}
