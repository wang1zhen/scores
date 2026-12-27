\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 61 页。

"viola-32" = \absolute {
  \clef alto \key bes \major \numericTimeSignature \time 4/4
  \tempo "Andante"
  \voiceOne
  s8 bes'4. bes'8 bes'4.^4 | % 1
  s8 c''4. c''8 c''4.^4 | % 2
  s8 d''4. d''8 d''4.^3 | % 3
  s8 ees''4. ees''8 ees''4.^4 | % 4
  s8 \slurFromLower f''4.( bes''8 a'' g'' f'') | % 5
  s8 \slurFromLower ees''4.( a''8 g'' f'' ees'') | % 6
  s8 \slurFromLower d''4.( g''8 d'' g'' f'') | % 7
  ees''8( g'' f'' ees'' d'' f'^4 ees'^1 d') | % 8
  d'4.(^2 c'8) c'2 | % 9
  f'8( f'4.^2 f'8 a' g' f') | % 10
  e'!8( f' g' a' bes'^2 d''^4 c''^3 bes')^2 | % 11
  s8 a'4. a'8 a'4.^4 | % 12
  s8 bes'4. bes'8 bes'4.^4 | % 13
  s8 c''4. c''8 c''4.^4 | % 14
  s8 d''4. d''8 d''4.^3 | % 15
  s8 c''4. f''8 a' bes'^0 c'' | % 16
  bes'8( d''^1 c''^4 bes'^1 a' f' g' e') | % 17
  s4 r8 c'' c''2 | % 18
  s8 c''4.~ c''4.^4 bes'8 | % 19
  a'4^2 r8 c'' c''2 | % 20
  s8 c''4.~ c''4.^4 bes'8 | % 21
  a'4^2 f'2\upbow f'4^2 | % 22
  f'2. f'4^1 | % 23
  f'2( f'8 ges' g'! a') | % 24
  bes'4 bes'2.\upbow | % 25
  bes'4 bes'2.^1 | % 26
  bes'2( bes'8 ces''^1 c''! d'') | % 27
  ees''4^3 ees''^3 d''8(^2 c'' d'' e'') | % 28
  f''4^3 f''^3 ees''!8(^2 f'' d'' ees'') | % 29
  c''8(^2 d'' bes' c'' a' bes' c'' des'') | % 30
  c''8( bes' a' g'^1 f'^1 f' f' f') | % 31
  s8 bes'4. bes'8 bes'4.^4 | % 32
  s8 ees'4. ees'8 ees'4.^4 | % 33
  s8 c''4. c''8 c''4.^4 | % 34
  s8 f'4. f'8 f'4.^4 | % 35
  s8 ees''4. ees''8( e''^3 f'' ees''!) | % 36
  d''4 s2. | % 37
  r8( c' d' ees' f' g' a' bes') | % 38
  r8( g' a' bes' c''^1 d'' ees'' f'') | % 39
  r8( c' d' ees' f'^1 g' a' bes') | % 40
  r8( g' a' bes' c''^1 d'' ees'' f'') | % 41
  s4 bes'4 bes'4. bes'8^4 | % 42
  bes'4( a'8 g' f' ees'^1 d' c') | % 43
  \oneVoice <f c'>2_( <d bes>4) r \bar "|." % 44
}

"viola-32-lower" = \absolute {
  \key bes \major \numericTimeSignature \time 4/4
  \voiceTwo
  bes'8 _( a' g' f' ees' d'_3 c'_2 bes) | % 1
  c''8^1 _( bes' a' g' f' ees'_3 d' c') | % 2
  d''8^1 _( c'' bes' a' g' f'_2 ees' d') | % 3
  ees''8^1 _( d'' c'' bes' a'_2 g'_3 f' ees') | % 4
  f''8^1 ees'' d'' c'' bes'4. r8 | % 5
  ees''8^1 d'' c'' bes' a'4. r8 | % 6
  d''8^1 c'' bes' a' g'2 | % 7
  c''8 bes' a' c'' bes' d'_0 c'_3 bes | % 8
  bes4.(_4 a8) a2 | % 9
  f8 g_0 a bes c'2 | % 10
  c'4 c'2._1 | % 11
  a'8^0 _( g' f' e' d' c' bes a) | % 12
  bes'8 _( a' g' f' e'_2 d'_3 c'_2 bes)_1 | % 13
  c''8^1 _( bes' a' g' f' e'_3 d' c') | % 14
  d''8 _( c'' bes' a' g' f'_2 e' d') | % 15
  c''8^1 _( bes' a' g' f' f'_2 g' a') | % 16
  g'8 bes'_3 a'_0 g'_3 f' d' bes c' | % 17
  f'4 ^\downbow \clearScript c''8 ^\upbow_1 _( bes'_4 a' g' f' a') | % 18
  bes'8_4 _( a' g' f' e'_3 d' c'4_1 | % 19
  f'4_4) c''8_1 _( bes'_4 a' g' f' a') | % 20
  bes'8_4 _( a' g' f' e'_3 d' c'4_1 | % 21
  f'4_4) f8 _( g a f g_0 a) | % 22
  bes8 _( g a bes c' a bes c') | % 23
  d'8 bes c' d' ees'2 | % 24
  d'4 bes8 _( c' d' bes c'_1 d') | % 25
  ees'8 _( c' d'_0 ees' f' d' ees' f') | % 26
  g'8 ees' f' g' aes'2 | % 27
  g'8_2 _( f' g'_2 a'!_4) bes'2 | % 28
  a'8_2 _( g' a'_2 b'_4) c''_4 a' bes'! g' | % 29
  a'8_4 f' g' ees' f' d' ees' e' | % 30
  f'4. f'8_4 f'_4 ees'!_4 d' c' | % 31
  bes'8^1 _( a' g' f' ees' d'_3 c' bes) | % 32
  ees'8^1 _( d' c' bes aes g_3 f ees) | % 33
  c''8^1 _( bes' a'! g' f' e'_3 d' c') | % 34
  f'8^1 _( e' d' c' bes a_3 g f) | % 35
  ees''!8^1 _( d'' c'' bes') a'_2 g'_2 f'4 | % 36
  bes'4 <ees' g'>8^( c'') <d' c''>^( bes') <c' bes'>^( a') | % 37
  bes2_4 bes_1 | % 38
  f'2_4 f'_1 | % 39
  bes2_4 bes_1 | % 40
  f'2_4 f'_1 | % 41
  bes'4^1 _( a'8 g' f' ees' d'_3 c'_2) | % 42
  bes2 bes8 bes_2 bes f | % 43
  s1 \bar "|." % 44
}
