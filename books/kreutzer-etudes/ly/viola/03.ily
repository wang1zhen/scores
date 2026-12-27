\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 8 页。

"viola-03-bowings" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." c''16\tenuto a'\tenuto d''\tenuto c''\tenuto bes'\tenuto g'\tenuto c''\tenuto bes'\tenuto a'\tenuto f'\tenuto bes'\tenuto a'\tenuto g'\tenuto e'\tenuto a'\tenuto g'\tenuto \bar "||"
  \mark \markup \small \bold "2." c''16\staccato a'\staccato d''\staccato c''\staccato bes'\staccato g'\staccato c''\staccato bes'\staccato a'\staccato f'\staccato bes'\staccato a'\staccato g'\staccato e'\staccato a'\staccato g'\staccato \bar "||"
  \mark \markup \small \bold "3." c''16( a') d'' c'' bes'( g') c'' bes' a'( f') bes' a' g'( e') a' g' \bar "||"
  \mark \markup \small \bold "4." c''16 a' d''( c'') bes' g' c''( bes') a' f' bes'( a') g' e' a'( g') \bar "||"
  \mark \markup \small \bold "5." c''16 a'( d'') c''( bes') g'( c'') bes'( a') f'( bes') a'( g') e'( a') g'\laissezVibrer \bar "||"
  \mark \markup \small \bold "6." c''16( a' d'') c''\staccato bes'( g' c'') bes'\staccato a'( f' bes') a'\staccato g'( e' a') g'\staccato \bar "||"
  \mark \markup \small \bold "7." c''16\staccato a'( d'' c'') bes'\staccato g'( c'' bes') a'\staccato f'( bes' a') g'\staccato e'( a' g') \bar "||"
  \mark \markup \small \bold "8." c''16( a') d''\staccato( c''\staccato) bes'( g') c''\staccato( bes'\staccato) a'( f') bes'\staccato( a'\staccato) g'( e') a'\staccato( g'\staccato) \bar "||"
  \mark \markup \small \bold "9." c''16( a' d'' c'') bes'( g' c'' bes') a'( f' bes' a') g'( e' a' g') \bar "||"
  \mark \markup \small \bold "10." c''16(\=1( a' d'' c'' bes' g' c'' bes') a'( f' bes' a' g' e' a' g')\=1) \bar "||"
  \mark \markup \small \bold "11." c''16\staccato a'\staccato d''\staccato c''\staccato bes'\staccato g'\staccato c''\staccato bes'\staccato a'\staccato f'\staccato bes'\staccato a'\staccato g'\staccato e'\staccato a'\staccato g'\staccato \bar "||"
  \mark \markup \small \bold "12." c''16( a' d'' c'') bes'\staccato( g'\staccato c''\staccato bes'\staccato) a'( f' bes' a') g'\staccato( e'\staccato a'\staccato g'\staccato) \bar "||"
}

"viola-03" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 4/4
  \tempo "Allegro moderato"
  c''16 a' d'' c'' bes' \hold "3" g'\startTextSpan c'' bes'\stopTextSpan a'^0 \hold "2" f'\startTextSpan bes' a'^0\stopTextSpan g' \hold "1" e'\startTextSpan a'^4 g'\stopTextSpan | % 1
  f'16 d' g' f' e' \hold "3" c'\startTextSpan f' e'\stopTextSpan d'^0 \hold "2" bes\startTextSpan e' d'^0\stopTextSpan c' \hold "1" a\startTextSpan d'_4 c'\stopTextSpan | % 2
  bes16 g c' bes a f bes a g_4 e a g_0 f d g f | % 3
  e16 c f d g_4 e a g_0 f d g e a f bes a | % 4
  g16_0 e a f bes g_0 c' bes a f bes g_0 c' a d' c' | % 5
  bes16 g c' a d'^4 bes e' d' c' a d'^4 bes e' c' f' e' | % 6
  d'16^4 bes e' c' f' d' g' f' e' c' f' d' g' e' a'^4 g' | % 7
  f'16 d' g' e' a'^4 f' bes' a' g' e' a' f' bes' g' c'' bes' | % 8
  a'16^0 f' bes' g' c'' a' d'' c'' bes' g' c'' a' d'' bes' e'' d'' | % 9
  c''16 a' d'' bes' e'' c'' f''^4 e'' d'' bes' e'' c'' f'' d'' g''^4 f'' | % 10
  e''16 c'' f'' d'' g'' e'' a''^4 g'' f'' d'' g'' e'' \clef treble a'' f'' bes''^4 a'' | % 11
  g''16 e'' a'' f'' bes'' g'' c'''^4 bes'' a'' c''' f''^1 a'' g'' bes'' e''^1 g'' | % 12
  \clef alto f''16 a'' d''^1 f'' e'' g'' c''^1 e'' d'' f'' bes'^1 d'' c'' e'' a'^0 c'' | % 13
  bes'16 d'' g'^1 bes' a' c'' f'^1 a' g' bes' e'^1 g' f' a' d'^0 f' | % 14
  e'16 g' c'^1 e' d' f' bes^1 d' c' e' a^1 c' bes d'_4 g bes | % 15
  a16 c' f_1 a g bes e_1 g_3 f a c' f' a' f' c' a | % 16
  f1 | % 17
  \bar "|."
}
