\version "2.24.4"

"viola-113" = \absolute {
  \clef alto \key c \major \time 4/4
  \tempo "Moderato con moto"
  \voiceOne e'2^(\mf\downbow e') | % 1
  \oneVoice e'8^(_\=1(\staccato\upbow g'\=1)\staccato b'_\=1(\staccato c''\=1)\staccato <e' e''>2)\tenuto | % 2
  \voiceOne e'2^( e') | % 3
  \oneVoice e''8^(_\=1(\staccato b'\=1)\staccato d''_\=1(\staccato c''\=1)\staccato <f' a'>2)\tenuto | % 4
  \voiceOne a'2 a' | % 5
  \oneVoice b8(\staccato d'\staccato e'\staccato f'\staccato <d' b'>2)\tenuto | % 6
  \voiceOne a'2 a' | % 7
  \oneVoice b'8(\staccato a'\staccato g'\staccato f'\staccato <c' e'>2)\tenuto | % 8
  \voiceOne e'2 e' | % 9
  \oneVoice e'8(\staccato g'\staccato b'\staccato c''\staccato <e' e''>2)\tenuto | % 10
  \voiceOne e'2 e' | % 11
  \oneVoice e''8(\staccato d''\staccato c''\staccato b'\staccato <f' a'>2)\tenuto | % 12
  \voiceOne a'2 a' | % 13
  \oneVoice cis'8(\staccato d'\staccato f'\staccato a'\staccato <d'_0 f''^4>2)\tenuto | % 14
  \voiceOne a'2 a' | % 15
  \oneVoice f''8(\staccato b'\staccato e''\staccato d''\staccato <e' c''>2)\tenuto | % 16
  \voiceOne e'2 e' | % 17
  \oneVoice e'8(\staccato g'\staccato e'\staccato g'\staccato <b_3 f'^2>2)\tenuto | % 18
  \voiceOne d'2 d' | % 19
  \oneVoice g'8(\staccato d'\staccato e'\staccato f'\staccato <c' e'>2)\tenuto | % 20
  \voiceOne e'2 e' | % 21
  \oneVoice e'8(\staccato c''\staccato g'\staccato e'\staccato <b_3 f'^2>2)\tenuto | % 22
  \voiceOne d'2 d' | % 23
  \oneVoice b'8(\staccato a'\staccato f'\staccato b\staccato^3 <e c'^3>2)\tenuto | % 24
  \voiceOne e'2 e' | % 25
  \oneVoice e'8(\staccato g'\staccato c''\staccato e'\staccato <b_3 f'^2>2)\tenuto | % 26
  \voiceOne d'2 d' | % 27
  \oneVoice g'8(\staccato f'\staccato e'\staccato d'\staccato <c' e'>2)\tenuto | % 28
  \voiceOne e'2 e' | % 29
  \oneVoice e'8(\staccato g'\staccato e''\staccato e'\staccato <b f'>2)\tenuto | % 30
  \voiceOne d'2 d' | % 31
  \oneVoice g'8(\staccato f'\staccato a\staccato b\staccato <c c'>2)\tenuto \bar "|." % 32
}

"viola-113-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  c'8( g c' g) c'( g c' g) | % 1
  s1 | % 2
  c'8( g c' g) c'( g c' g) | % 3
  s1 | % 4
  f'8( d' f' d' f' d' f' d') | % 5
  s1 | % 6
  f'8( d' f' d' f' d' f' d') | % 7
  s1 | % 8
  c'8( g c' g c' g c' g) | % 9
  s1 | % 10
  c'8( g c' g c' g c' g) | % 11
  s1 | % 12
  f'8( d' f' d' f' d' f' d') | % 13
  s1 | % 14
  f'8( d' f' d' f' d' f' d') | % 15
  s1 | % 16
  c'8( g c' g c' g c' g) | % 17
  s1 | % 18
  b8(_2 g b g b g b g) | % 19
  s1 | % 20
  c'8( g c' g c' g c' g) | % 21
  s1 | % 22
  b8(_2 g b g b g b g) | % 23
  s1 | % 24
  c'8( g c' g c' g c' g) | % 25
  s1 | % 26
  b8(_2 g b g b g b g) | % 27
  s1 | % 28
  c'8( g c' g c' g c' g) | % 29
  s1 | % 30
  b8( g b g b g b g) | % 31
  s1 \bar "|." % 32
}
