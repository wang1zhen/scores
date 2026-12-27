\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 15–16 页。

"viola-09" = \absolute {
  \clef alto \key bes \major \numericTimeSignature \time 3/4
  \tempo "Allegro"
  bes16_(\=1(\p^1 d' c' d' bes d' c' d' bes d' c' d') | % 1
  bes16_( d' c' d' bes d' c' d' bes d' c' d')\=1) | % 2
  ees16^(\=1(_1 g f g ees g f g ees g f g) | % 3
  ees16^( g f g ees g f g ees g f g)\=1) | % 4
  c'16_(\=1(^1 ees' d' ees' c' ees' d' ees' c' ees' d' ees') | % 5
  c'16_( ees' d' ees' c' ees' d' ees' c' ees' d' ees')\=1) | % 6
  f16^(\=1( a g a f a g a f a g a) | % 7
  f16^( a g a f a g a f a g a)\=1) | % 8
  a16(_1 c' bes c' a c' bes c' a c' bes c') | % 9
  c'16(^2 ees' d' ees' c' ees' d' ees' c' ees' d' ees') | % 10
  bes16( d' c' d' bes d' c' d' bes d' c' d') | % 11
  e'16(^1^"D" g' f' g' e' g' f' g' e' g' f' g') | % 12
  f'16( a' g' a' f' a' g' a' f' a' g' a') | % 13
  ees'!16( a' g' a' ees' a' g' a' ees' a' g' a') | % 14
  d'16(^0 bes'^4 a'^3 bes'^4 d' bes' a' bes' d' bes' a' bes') | % 15
  \hold "1" e'16(^1\startTextSpan bes'^4 a'^3 bes'^4 e' bes' a' bes' e' bes' a' bes')\stopTextSpan | % 16
  f'16(^2 a' g' a' f' a' g' a' f' a' g' a') | % 17
  f'2 r4 | % 18
  bes'16_(\=1(^1^"A" d'' c'' d'' bes' d'' c'' d'' bes' d'' c'' d'') | % 19
  bes'16_( d'' c'' d'' bes' d'' c'' d'' bes' d'' c'' d'')\=1) | % 20
  e'16_(\=1( g' f' g' e' g' f' g' e' g' f' g') | % 21
  e'16_( g' f' g' e' g' f' g' e' g' f' g')\=1) | % 22
  a'16_(\=1(^0 c'' bes' c'' a' c'' bes' c'' a' c'' bes' c'') | % 23
  a'16_( c'' bes' c'' a' c'' bes' c'' a' c'' bes' c'')\=1) | % 24
  d'16_(\=1(^0 f'^2 e' f' d' f' e' f' d' f' e' f') | % 25
  d'16_( f' e' f' d' f' e' f' d' f' e' f')\=1) | % 26
  g'16(^1 bes' a' bes' g' bes' a' bes' g' bes' a' bes') | % 27
  f'16(^1 bes'^4 a'^3 bes'^4 f' bes' a' bes' f' bes' a' bes') | % 28
  \hold "1" e'16(^1\startTextSpan bes'^4 a'^3 bes'^4 e' bes' a' bes' e' bes' a' bes')\stopTextSpan | % 29
  d'16(^0 bes'^4 a'^3 bes'^4 d' bes' a' bes' d' bes' a' bes') | % 30
  c'16(^2 d' b d' c' d' b d' c' d' b d') | % 31
  c'2 r4 | % 32
  c''16_(\=1(^2^"A" d'' b' d'' c'' d'' b' d'' c'' d'' b' d'') | % 33
  c''16_( d'' b' d'' c'' d'' b' d'' c'' d'' a' c'')\=1) | % 34
  bes'!16_(\=1( c'' a' c'' bes' c'' a' c'' bes' c'' a' c'') | % 35
  bes'16_( c'' a' c'' bes' c'' a' c'' bes' c'' g'^1 bes')\=1) | % 36
  a'16_(\=1( bes' g' bes' a' bes' g' bes' a' bes' g' bes') | % 37
  a'16_( bes' g' bes' a' bes' g' bes' a' bes' f'^1 a')\=1) | % 38
  g'16_(\=1( a' f' a' g' a' f' a' g' a' f' a') | % 39
  g'16_( bes'^2 a' c'' bes' c'' a' c'' bes' c'' g'^1 bes')\=1) | % 40
  a'16( bes' g' bes' a' bes' g' bes' a' bes' g' bes') | % 41
  a'16( c''^2^"D" bes' d'' c'' d'' bes' d'' c'' d'' a'^1 c'') | % 42
  bes'16( d'' c'' d'' bes' d'' c'' d'' a' d'' c'' d'') | % 43
  g'16(^1 bes' a' bes' g' bes' a' bes' f'^1 bes' a' bes') | % 44
  e'16(^1 g' f' g' e' g' f' g' e' g' f' g') | % 45
  e'16( bes'^3 a' bes' g' bes' a' bes' g' bes' a' bes') | % 46
  a'16( c'' bes' c'' a' c'' bes' c'' a' c'' bes' c'') | % 47
  f'16(^1_\fing "(2)" a' g' a' f' a' g' a' e' a' g'^1 a') | % 48
  d'16( f' e' f' d' f' e' f' d' f' e' f') | % 49
  d'16( a'^3 g' a' f' a' g' a' f' a' g' a') | % 50
  g'16( bes' a' bes' g' bes' a' bes' f' bes' a' bes') | % 51
  e'16(^1 g' f' g' e' g' f' g' d' g' f' g') | % 52
  c'16(^1 e' d' e' c' e' d' e' c' e' d' e') | % 53
  c'16( g'^3^"D" f' g' e' g' f' g' e' g' f' g') | % 54
  f'16(^1 a' g' a' f' a' g' a' f' a' g' a') | % 55
  g'16(^1 bes' a' bes' g' bes' a' bes' g' bes' a' bes') | % 56
  a'16(^1 c'' bes' c'' a' c'' bes' c'' a' c'' bes' c'') | % 57
  bes'16( d'' c'' d'' bes' d'' c'' d'' bes' d'' c'' d'') | % 58
  f'16(^2 a' g' a' f' a' g' a' f' a' g' a') | % 59
  e'16( g' f' g' e' g' f' g' e' g' f' g') | % 60
  f'16( a' g' a' f' a' g' a' f' a' g' a') | % 61
  f'2 r4 | % 62
  bes16_(\=1(\downbow^1 d' c' d' bes d' c' d' bes d' c' d') | % 63
  bes16_( d' c' d' bes d' c' d' bes d' c' d')\=1) | % 64
  ees16^(\=1( g f g ees g f g ees g f g) | % 65
  ees16^( g f g ees g f g ees g f g)\=1) | % 66
  c'16_(\=1(^1 ees' d' ees' c' ees' d' ees' c' ees' d' ees') | % 67
  c'16_( ees' d' ees' c' ees' d' ees' c' ees' d' ees')\=1) | % 68
  f16^(\=1( a g a f a g a f a g a) | % 69
  f16^( a g a f a g a f a g a)\=1) | % 70
  a16(_1^"G" c' bes c' a c' bes c' a c' bes c') | % 71
  c'16(^2 ees' d' ees' c' ees' d' ees' c' ees' d' ees') | % 72
  bes16( d' c' d' bes d' c' d' bes d' c' d') | % 73
  e'16(^1^"D" g' f' g' e' g' f' g' e' g' f' g') | % 74
  f'16( a' g' a' f' a' g' a' f' a' g' a') | % 75
  ees'!16( a' g' a' ees' a' g' a' ees' a' g' a') | % 76
  d'16(^0 bes'^4 a' bes' d' bes' a' bes' d' bes' a' bes') | % 77
  \hold "1" e'16(^1\startTextSpan bes'^4 a' bes' e' bes' a' bes' e' bes' a'\stopTextSpan bes') | % 78
  f'16(^2 a' g' a' f' a' g' a' f' a' g' a') | % 79
  f'2 r4 | % 80
  bes'16(^1^"A" d''^3 c'' d'' ees' g' f' g' c''^1 ees'' d'' ees'') | % 81
  f'16( a' g' a' d''^1 f'' ees'' f'' g' bes' a' bes') | % 82
  ees''16(^1 g'' f'' g'' a' c'' bes' c'' d''^1 f'' ees'' f'') | % 83
  g'16( bes' a' bes' c''^1 ees'' d'' ees'' f' a' g' a') | % 84
  bes'16(^1 d'' c'' d'' ees' g' f' g' a'^0 c'' bes' c'') | % 85
  d'16( f' ees' f' g'^1 bes' a' bes' c' ees' d' ees') | % 86
  f'16(^1 a' g' a' bes d' c' d' ees'^1 g' f' g') | % 87
  a16( c' bes c' d'^0 f' ees' f' g bes a bes) | % 88
  c'16(^1 ees' d' ees' c' ees' d' ees' bes^1 ees'^4 d' ees') | % 89
  a16(^1 ees'^4 d' ees' a ees' d' ees' g^0 ees'^4 d' ees') | % 90
  f16(_2 g e g f g e g f g d_1 f) | % 91
  ees!16( f d f ees f d f ees f c ees) | % 92
  d16( f ees f d f ees f d f ees f) | % 93
  ees16(_1 g f g ees g f g ees g f g) | % 94
  f16(_1 bes a bes f bes a bes f bes a bes) | % 95
  f16( a g a f a g a f a g a) | % 96
  bes16(^1 d' c' d' bes d' c' d' bes d' c' d') | % 97
  bes16( f'^3 ees' f' d' f' ees' f' d' f' ees' f') | % 98
  d'16(^0 d''^3^"A" c'' d'' bes' d'' c'' d'' bes' d'' c'' d'') | % 99
  bes'16( f''^3 ees'' f'' d'' f'' ees'' f'' d'' f'' ees'' f'') | % 100
  d''4~ d''16 bes'( c'') d''\staccato ees''\staccato f''\staccato^1 g''\staccato a''\staccato | % 101
  bes''2. \bar "|." % 102
}
