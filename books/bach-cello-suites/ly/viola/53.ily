\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 33 页

"viola-53" = \absolute {
  \clef alto \key c \minor \numericTimeSignature \time 3/2 \partial 8
  \voiceOne
  \oneVoice c'8\upbow\mf | % 0
  <c c'>4.( d'8^0) ees'( f' g' aes') g'( f' g') ees' | % 1
  <d b f'>4.( ees'8) ees'( d' c' b!) c'4. d'8 | % 2
  <ees g>4.( c'16 b) c'4 d'^2 f'8( ees' d' c') | % 3
  <f c' aes'>4.( f'8^2) \grace { c''8( } b'4) <ees' c''> \voiceOne d'4.( g'8) | % 4
  ees'4.( d'8^0) \oneVoice c'(^1 d' ees' f' g' aes' c'' bes'!) | % 5
  <g_0 ees' bes'^1>4.( aes'8) g'( f' ees' d'^0) d'(^3 ees') a8.(^1\downbow f'16) | % 6
  ees'8(\> d'^0 c'^2 bes\!) bes'4.(\mp^3 c''8) bes'( a' bes') g' | % 7
  <ees' c''>4.( bes'8) bes'( a' g' fis') g'4.( a'8) | % 8
  \voiceOne g'8( fis'^2 e' d') d''4 c''8( b') c''4 d''\upbow | % 9
  \oneVoice <c'_1 g' ees''^2>4.(\mf d''8) c''( bes'! a' bes') fis'4.(\trill g'8) | % 10
  a8( fis'^3 c''^2 d'') \grace { c''8^( } <g d' bes'>4) c'8.(\downbow a'16^4) \voiceOne a'4.(^0\trill g'8) | % 11
  \barLength 11/8 \oneVoice g'4~ g'16 f'!\=1(( ees' d' ees'8.) c'16\staccato\=1) <g g'>2 r8 \bar ":|.|:" % 12
  \continueBar \partial 8 d''8\f^1\upbow | % 13
  \barLength 3/2 <g b' d''>4.( ees''8) d''(^3 c'' b') c''16( d'') g'4.( aes'8) | % 14
  <a f'>4.( ees'8) d'( ees' f') aes'!\upbow <b g'>4 <g f'> | % 15
  \voiceOne f'8(\> ees' d' c'\!) aes'4\mf^2 g'^2^1 \oneVoice <aes_1 ees' c''^2>4.( des''8) | % 16
  <\parenthesize g e'>4.(\trill f'8^1) g'( aes' bes' c'') des''4 <e'! c''>\upbow | % 17
  \voiceOne bes'8( aes' g'^2 f') ees'!( des'! ees') c' \oneVoice des' f'( g' aes') | % 18
  aes'8( g' f' ees') \voiceOne ees''4.( f''8) bes'4.(^1^\trillParen aes'8^4) | % 19
  \oneVoice aes'4. g'8\p aes'( bes' c'' d''!) d''4.(_2^\trillParen c''16 d'') | % 20
  <g'_2 ees''^3>4.( bes'8^1) c''4 <ees' g'^1> \voiceOne g'8( aes' d'^0 bes'^3) | % 21
  aes'8(\> g' f'^2 ees'\!) \oneVoice g'(\mp^1 a') g'( a') a'4.(^2^\trillParen g'16 a') | % 22
  \voiceOne bes'4.(^2 a'8^1) c''[(^3 b']^2) c''4^2 bes'!8[(^2 aes'!]^1) g'[(^4 f']^3) | % 23
  f'4.(^2 g'8) ees'4 f8_3^\fing "(2)"\downbow_( d') d'4.^0^\trillParen c'8\upbow^\fing "(2)" | % 24
  \barLength 11/8 \oneVoice c'4. g16(\mf f ees f g8) <c g ees' c''>2 r8 \bar ":|." % 25
}

"viola-53-lower" = \absolute {
  \key c \minor \numericTimeSignature \time 3/2 \partial 8
  \voiceTwo
  s8 | % 0
  s1. | % 1
  s1. | % 2
  s1. | % 3
  s1 g2 | % 4
  <c g>4. s8 s1 | % 5
  s1. | % 6
  s1. | % 7
  s1. | % 8
  d'8 s4. r4 f'!_\markup \italic "cresc." ees'! d' | % 9
  s1. | % 10
  s1 d'4. s8 | % 11
  \barLength 11/8 s1 s4. | % 12
  \partial 8 s8 | % 13
  \barLength 3/2 s1. | % 14
  s1. | % 15
  c'8 s4. r4 <bes!_4 d'> s2 | % 16
  s1. | % 17
  f'8 s4. s1 | % 18
  s2 <c' aes'>4 s ees'4 s | % 19
  s1. | % 20
  s1 f'8 s4. | % 21
  ees'8 s4. s1 | % 22
  d'4_1 s2 ees'4_1 f'8_3 s d'_0 s | % 23
  b4_3 g c' s g4. s8 | % 24
  \barLength 11/8 s1 s4. \bar ":|." % 25
}
