\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 21–22 页

"viola-06" = \absolute {
  \clef alto \key c \minor \numericTimeSignature \time 3/4
  \tempo "Adagio"
  \voiceOne
  g'4.^1 c''8^3( b'^3 aes') | % 1
  g'4.^\markup \italic "simile" g'8^2( f'^2 ees') | % 2
  d'4.^2 f'8( d'^3 c'^1) | % 3
  \repeat tremolo 4 { c'64^1( ees' } \repeat tremolo 4 { c'64 ees' } \repeat tremolo 4 { b64^1 d'^3) } \repeat tremolo 4 { aes64^1( d' } \repeat tremolo 4 { g64 c' } \repeat tremolo 4 { g64 b!^3) } | % 4
  \slashedGrace { c8( } g'4.^1) g'8( aes'^2 aes'^2) | % 5
  aes'4.^2 aes'8( g'^1 g'^2) | % 6
  f'4.^2 ges'8^2( f'^2 ees'^1) | % 7
  \repeat tremolo 4 { d'64^0( f'^3 } \repeat tremolo 4 { d'64^0 bes'^4 } \repeat tremolo 4 { ees'64 bes') } \repeat tremolo 4 { d'64^0( f' } \repeat tremolo 4 { ees'64 g' } \repeat tremolo 4 { d'64 bes'^4) } | % 8
  \repeat tremolo 4 { ees'64( bes'^4 } \repeat tremolo 4 { ees'64 b'^4 } ees'8) \repeat tremolo 4 { ees'64^1( ges' } \repeat tremolo 4 { ges'64^1 a' } \repeat tremolo 4 { a'64^1 c'') } | % 9
  bes'8^"A"^1( ees''^2) ees'4( \repeat tremolo 4 { d'64 f' } \repeat tremolo 4 { aes64 d') } | % 10
  ees'4.^4 bes8( c' ces') | % 11
  ces'4^2( bes8^1)[ bes( ces' ces')] | % 12
  ces'4^2( bes8^1)[ ees'^1( ees') f']( | % 13
  f'8^1)[ g'^2( g') bes'!^1( bes') d''^2]( | % 14
  ees''8^2)[ ees''^1( f''^2) fis''^2( \clef treble a''!^2 fis''^2)] | % 15
  g''8^2( ees''^2 bes'^1) \repeat tremolo 4 { ees'64 g' } \clef alto \repeat tremolo 4 { d'64^0 f' } \repeat tremolo 4 { aes64 d'^4 } | % 16
  \repeat tremolo 4 { g64 ees' } \repeat tremolo 4 { g64 d'! } \repeat tremolo 4 { g64 des' } \repeat tremolo 4 { aes64 c' } \repeat tremolo 4 { aes64 ces' } \repeat tremolo 4 { aes64 bes } | % 17
  \repeat tremolo 4 { aes64^1 bes^3 } \repeat tremolo 4 { aes64 bes } \repeat tremolo 4 { g64^0 bes } \repeat tremolo 4 { g64 bes } \repeat tremolo 4 { g64 b } \repeat tremolo 4 { g64 b } \bar ":|." % 18
  \repeat tremolo 4 { c'64 e' } \repeat tremolo 4 { c'64 e' } \repeat tremolo 4 { c'64 e' } \repeat tremolo 4 { c'64 e' } \repeat tremolo 4 { d'64 f' } \repeat tremolo 4 { e'!64 g' } | % 19
  \repeat tremolo 4 { f'64^1( aes' } \repeat tremolo 4 { g'64^1 bes' } \repeat tremolo 4 { aes'64^1 c'') } \repeat tremolo 4 { aes'64( c'' } \repeat tremolo 4 { g'64^1 bes' } \repeat tremolo 4 { f'64^1 aes') } | % 20
  \repeat tremolo 4 { e'64^1( g' } \repeat tremolo 4 { e'64 g' } \repeat tremolo 4 { e'64 g') } \repeat tremolo 4 { bes64^1( des' } \repeat tremolo 4 { aes64^1 c' } \repeat tremolo 4 { g64 bes) } | % 21
  f'8( g' aes') g'( f' ees') | % 22
  \slashedGrace { d8( } \repeat tremolo 4 { d'64^1)^\=1( fis' } \repeat tremolo 4 { d'64 fis' } \repeat tremolo 4 { d'64 fis'\=1) } \repeat tremolo 4 { d'64( fis' } \repeat tremolo 4 { e'64^1 g' } \repeat tremolo 4 { fis'!64^1 aes') } | % 23
  \repeat tremolo 4 { g'64^1( bes' } \repeat tremolo 4 { a'64^1 c'' } \repeat tremolo 4 { bes'64^1 d'') } \repeat tremolo 4 { bes'64( d'' } \repeat tremolo 4 { a'64^1 c'' } \repeat tremolo 4 { g'64 bes') } | % 24
  \repeat tremolo 4 { fis'64( a' } \repeat tremolo 4 { fis'64 a' } \repeat tremolo 4 { fis'64 a') } \repeat tremolo 4 { c'64^1( ees' } \repeat tremolo 4 { bes64^1 d' } \repeat tremolo 4 { a64^1 c') } | % 25
  g'8( a' bes') a'( g' f') | % 26
  f'4( e'8)[ ees'( ees' ees')] | % 27
  aes'8^3( g'^2 ges'^2) f'^2( fes' ees') | % 28
  ges'4^2( f'8^2)[ ges'^2( f' f')] | % 29
  bes'8^3( a'!^2 aes'^2) g'^2( ges'^2 f'^1) | % 30
  aes'!4^2( g'8^2)[ aes'( g' g')] | % 31
  c''8( bes'^2 aes'!^2) f'( aes' f') | % 32
  bes'8^4( aes'^2 g'^2) ees'( g' ees') | % 33
  aes'8^4( g'^3 f'^2) d'( f' d') | % 34
  g'8( f'^1 ees'^1) \repeat tremolo 4 { ees'64( g' } \repeat tremolo 4 { ees'64 g' } \repeat tremolo 4 { ees'64 fis'^3) } | % 35
  \repeat tremolo 4 { g'64^1( bes' } \repeat tremolo 4 { g'64 bes') } \repeat tremolo 4 { c''64^1( ees'' } \repeat tremolo 4 { ees''64^1 g'' } \repeat tremolo 4 { d''64^1 f'' } \repeat tremolo 4 { c''64^1 ees'') } | % 36
  \repeat tremolo 4 { b'64^1( d'' } \repeat tremolo 4 { aes'!64^1 c'') } \repeat tremolo 4 { g'64^1( b' } \repeat tremolo 4 { f'64^1 aes' } \repeat tremolo 4 { ees'64^1 g' } \repeat tremolo 4 { c'64^2^"C" ees'^4) } | % 37
  \repeat tremolo 4 { b64^1( d' } \repeat tremolo 4 { aes64^1 c' } \repeat tremolo 4 { g64^1 b) } \repeat tremolo 4 { f64^1( aes } \repeat tremolo 4 { ees64^1 g } \repeat tremolo 4 { d64^1 f) } | % 38
  \clef treble \slashedGrace { bes8( } g''4.) c'''8^3( b''^3 a''^2) | % 39
  g''4.^1 g''8^2( f''^2 ees''^2) | % 40
  d''4.^2 f''8( d''^3 c''^1) | % 41
  ees''4^2( d''8)[ d''^2( c''^2 b')] | % 42
  \clef alto bes'!4^2( a'8^2)[ aes'( g' aes')] | % 43
  aes'4^2( aes'8)[ aes'( g' g'^2)] | % 44
  aes'8( fis' g'^2) ees'^1( f'! d'^2) | % 45
  \repeat tremolo 4 { c'64^1( ees' } \repeat tremolo 4 { ees'64^1 g' } \repeat tremolo 4 { c'64^1 ees' } \repeat tremolo 4 { ees'64^1 g') } \repeat tremolo 4 { e'64( g' } \repeat tremolo 4 { g'64^1 bes') } | % 46
  \repeat tremolo 4 { aes'64^2( c'' } \repeat tremolo 4 { f'64^1 aes'^3) } \repeat tremolo 4 { ees'64^2^"G"( g' } \repeat tremolo 4 { c'64^1 ees' } \repeat tremolo 4 { d'64 f' } \repeat tremolo 4 { b64^1 d') } | % 47
  c'8( bes^2 a aes) b!4 | % 48
  c'8( bes^2 a aes) b!4 | % 49
  c'8^2( ees' c' ees' c' ees') | % 50
  c'4^\markup \italic "morendo（逐渐消隐）"( c' c') | % 51
  c'4( c' c'8) r\fermata \bar "|." % 52
}

"viola-06-lower" = \absolute {
  \key c \minor \numericTimeSignature \time 3/4
  \voiceTwo
  c'64^\=1(_([ ees'_2 c' ees'_\markup \italic "8" c' ees' c' ees'] c'64[ ees' c' ees'_\markup \italic "8" c' ees' c' ees'] c'64[ ees' c' ees'_\markup \italic "8" c' ees' c' ees'\=1))] c'64([ g'_4 c' g'_\markup \italic "8" c' g' c' g'] c'64[ g'_4 c' g'_\markup \italic "8" c' g' c' g'] c'64[ f' c' f'_\markup \italic "8" c' f' c' f')] | % 1
  \repeat tremolo 4 { c'64^\=1(( ees'^3 } \repeat tremolo 4 { c'64 ees' } \repeat tremolo 4 { c'64 ees'\=1)) } \repeat tremolo 4 { bes64( d' } \repeat tremolo 4 { aes64_1 c' } \repeat tremolo 4 { g64 bes) } | % 2
  \repeat tremolo 4 { f64_1^\=1(( aes } \repeat tremolo 4 { f64 aes } \repeat tremolo 4 { f64 aes\=1)) } \repeat tremolo 4 { f64( aes } \repeat tremolo 4 { fis64_2 a } \repeat tremolo 4 { fis64_2 a_4) } | % 3
  g4._2 f8_3 ees d | % 4
  \repeat tremolo 4 { c'64_1^\=1( ees' } \repeat tremolo 4 { c'64 ees' } \repeat tremolo 4 { c'64 ees'\=1) } \repeat tremolo 4 { c'64( e' } \repeat tremolo 4 { c'64 f' } \repeat tremolo 4 { ces'64 f') } | % 5
  \repeat tremolo 4 { bes64_1^\=1(( f'_4 } \repeat tremolo 4 { bes64 f' } \repeat tremolo 4 { bes64 f'\=1)) } \repeat tremolo 4 { b64_1( d'_4 } \repeat tremolo 4 { c'64_1 ees' } \repeat tremolo 4 { bes64_1 d') } | % 6
  \repeat tremolo 4 { aes64_1^\=1(( c' } \repeat tremolo 4 { aes64 c'_2 } \repeat tremolo 4 { aes64 c'\=1)) } \repeat tremolo 4 { aes64_1( c' } \repeat tremolo 4 { a64_2 c' } \repeat tremolo 4 { a64_2 c'_4) } | % 7
  bes8_2[ aes!_1\accent g ces'_3\accent bes aes_1\accent] | % 8
  g4 \repeat tremolo 4 { aes64 c' } a8_2[ c'_2_\markup \italic "cresc." ees'_2] | % 9
  \repeat tremolo 4 { ees'64 g' } \repeat tremolo 4 { g'64_1 bes' } \repeat tremolo 4 { g64\f bes } \repeat tremolo 4 { g64 bes } aes8 f | % 10
  \repeat tremolo 4 { ees64^\=1( g } \repeat tremolo 4 { ees64 g } \repeat tremolo 4 { ees64 g\=1) } \repeat tremolo 4 { ees64 g } \repeat tremolo 4 { ees64 aes } \repeat tremolo 4 { ees64 aes } | % 11
  \repeat tremolo 4 { d64_1\> aes^4 } \repeat tremolo 4 { d64 aes } \repeat tremolo 4 { ees64_1\! g } \repeat tremolo 4 { ees64_1 g } \repeat tremolo 4 { ees64 aes } \repeat tremolo 4 { ees64 aes } | % 12
  \repeat tremolo 4 { d64_1\> aes^4 } \repeat tremolo 4 { d64 aes } \repeat tremolo 4 { ees64_1\! g } \repeat tremolo 4 { g64_0 des' } \repeat tremolo 4 { aes64 ces' } \repeat tremolo 4 { a64_1 ees'^4 } | % 13
  \repeat tremolo 4 { bes64_1 d' } \repeat tremolo 4 { b64_1 f'^4 } \repeat tremolo 4 { c'64_1 ees' } \repeat tremolo 4 { d'64_0 aes'!_4 } \repeat tremolo 4 { ees'64 g' } \repeat tremolo 4 { f'64_1 aes' } | % 14
  \repeat tremolo 4 { g'64_1_\markup \italic "cresc." bes' } \repeat tremolo 4 { aes'64_1 c'' } \repeat tremolo 4 { a'64_1 c'' } \repeat tremolo 4 { a'64_1 c'' } \repeat tremolo 4 { c''64_1 ees'' } \repeat tremolo 4 { a'64_1 c'' } | % 15
  \repeat tremolo 4 { bes'64_1\f ees''_4 } \repeat tremolo 4 { g'64_1 bes'_3 } \repeat tremolo 4 { ees'64_1 g'_3 } bes8_\markup \italic "dim." aes f | % 16
  ees8_1[ ees ees ees_2 d d] | % 17
  ees4_2 ees d | % 18
  c4. c8 c c | % 19
  c8[ c c c c c] | % 20
  c4. c8 c c | % 21
  \repeat tremolo 4 { f64\f aes } \repeat tremolo 4 { g64 bes } \repeat tremolo 4 { aes64 c' } \repeat tremolo 4 { g64 bes } \repeat tremolo 4 { f64 aes } \repeat tremolo 4 { ees64 g } | % 22
  d'4._0\> d'8_0\p d'_0 d'_0 | % 23
  d'8_0_\markup \italic "cresc."[ d' d' d' d' d'] | % 24
  d'4._0 d'8_0 d'_0 d'_0 | % 25
  \repeat tremolo 4 { g64\f bes } \repeat tremolo 4 { a64 c' } \repeat tremolo 4 { bes64 d' } \repeat tremolo 4 { a64 c' } \repeat tremolo 4 { g64_0 bes } \repeat tremolo 4 { g64 b_3 } | % 26
  \repeat tremolo 4 { g64\> c' } \repeat tremolo 4 { g64 c' } \repeat tremolo 4 { g64\! c' } \repeat tremolo 4 { g64\< c' } \repeat tremolo 4 { g64 des' } \repeat tremolo 4 { g64 bes\! } | % 27
  \repeat tremolo 4 { aes64\f c'_2 } \repeat tremolo 4 { aes64_1 e' } \repeat tremolo 4 { aes64_1 ees'! } \repeat tremolo 4 { aes64_1 d'! } \repeat tremolo 4 { g64 des' } \repeat tremolo 4 { aes64 c' } | % 28
  \repeat tremolo 4 { a64_1\> ees' } \repeat tremolo 4 { a64 ees' } \repeat tremolo 4 { a64\! ees' } \repeat tremolo 4 { a64\< ees' } \repeat tremolo 4 { a64 ees' } \repeat tremolo 4 { a64 c'\! } | % 29
  \repeat tremolo 4 { bes64\f d' } \repeat tremolo 4 { bes64_1 fis' } \repeat tremolo 4 { bes64_1 f' } \repeat tremolo 4 { bes64_1 e' } \repeat tremolo 4 { a64_1 ees' } \repeat tremolo 4 { bes64_1 d' } | % 30
  \repeat tremolo 4 { b64_1\> f' } \repeat tremolo 4 { b64 f' } \repeat tremolo 4 { b64\! f' } \repeat tremolo 4 { b64\< f' } \repeat tremolo 4 { b64 f' } \repeat tremolo 4 { b64 d'\! } | % 31
  \repeat tremolo 4 { c'64_1\> e' } \repeat tremolo 4 { c'64_1 e'_3 } \repeat tremolo 4 { c'64_1 f'\! } \repeat tremolo 4 { f64\f aes } \repeat tremolo 4 { aes64_1 c' } \repeat tremolo 4 { f64 aes } | % 32
  \repeat tremolo 4 { bes64_1 d' } \repeat tremolo 4 { bes64_1\> d'_3 } \repeat tremolo 4 { bes64 ees'!\! } \repeat tremolo 4 { ees64\f g } \repeat tremolo 4 { g64_1 bes } \repeat tremolo 4 { ees64 g } | % 33
  \repeat tremolo 4 { aes64_1\> c' } \repeat tremolo 4 { aes64_1 c'_2 } \repeat tremolo 4 { aes64 d'\! } \repeat tremolo 4 { d64\f f } \repeat tremolo 4 { f64_1 aes } \repeat tremolo 4 { d64_1 f } | % 34
  \repeat tremolo 4 { g64\> b } \repeat tremolo 4 { g64_0 b_2 } \repeat tremolo 4 { g64 c'\! } bes!8\< aes aes\! | % 35
  g4\f g8[ g g g] | % 36
  g8[ g g g g g_0] | % 37
  g8_0[ g_\markup \italic "smorzando（渐消失）" g g g g] | % 38
  \repeat tremolo 4 { c''64_1\p^\=1( ees''_2 } \repeat tremolo 4 { c''64 ees'' } \repeat tremolo 4 { c''64 ees''\=1) } \repeat tremolo 4 { c''64 a'' } \repeat tremolo 4 { c''64 g'' } \repeat tremolo 4 { c''64 f'' } | % 39
  \repeat tremolo 4 { c''64_1^\=1( ees''_3 } \repeat tremolo 4 { c''64 ees'' } \repeat tremolo 4 { c''64 ees''\=1) } \repeat tremolo 4 { bes'64_1 d'' } \repeat tremolo 4 { aes'64_1 c'' } \repeat tremolo 4 { g'64_1 bes' } | % 40
  \repeat tremolo 4 { f'64_1^\=1( aes' } \repeat tremolo 4 { f'64 aes' } \repeat tremolo 4 { f'64 aes'\=1) } \repeat tremolo 4 { f'64 aes' } \repeat tremolo 4 { f'64_2 aes'_4 } \repeat tremolo 4 { f'64_2 a'_4 } | % 41
  \repeat tremolo 4 { g'64_1 c'' } \repeat tremolo 4 { g'64 c'' } \repeat tremolo 4 { g'64 b' } \repeat tremolo 4 { f'!64_1 b' } \repeat tremolo 4 { ees'64_1 g' } \repeat tremolo 4 { d'64_0 f' } | % 42
  \repeat tremolo 4 { des'64_1 e'_3 } \repeat tremolo 4 { des'64 e' } \repeat tremolo 4 { c'64_1 f'_4 } \repeat tremolo 4 { c'64 f' } \repeat tremolo 4 { c'64 e' } \repeat tremolo 4 { c'64_1 f' } | % 43
  \repeat tremolo 4 { b64_1 f' } \repeat tremolo 4 { b64 f' } \repeat tremolo 4 { bes64_1 f' } \repeat tremolo 4 { b64_1 f' } \repeat tremolo 4 { c'64_1 ees' } \repeat tremolo 4 { bes64_1 des' } | % 44
  \repeat tremolo 4 { aes64_1 c'_3 } \repeat tremolo 4 { aes64 c' } \repeat tremolo 4 { g64 ees' } \repeat tremolo 4 { g64 c' } \repeat tremolo 4 { g64 d' } \repeat tremolo 4 { g64 d'! } | % 45
  c8[ c c c c c] | % 46
  c8[ c g_0 g g g] | % 47
  \repeat tremolo 4 { c64\p ees! } \repeat tremolo 4 { c64 e_3 } \repeat tremolo 4 { c64 f } \repeat tremolo 4 { c64 f } \repeat tremolo 4 { c64^\=1( d } \repeat tremolo 4 { c64 d\=1) } | % 48
  \repeat tremolo 4 { c64 ees! } \repeat tremolo 4 { c64 e_3 } \repeat tremolo 4 { c64 f } \repeat tremolo 4 { c64 f } \repeat tremolo 4 { c64\>^\=1( d } \repeat tremolo 4 { c64 d\=1)\! } | % 49
  \repeat tremolo 4 { c64 ees! } \repeat tremolo 4 { c64 g } \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 g } \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 g } | % 50
  \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 ees } | % 51
  \repeat tremolo 4 { c64\pp ees } \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 ees } \repeat tremolo 4 { c64 ees } s8 \bar "|." % 52
}
