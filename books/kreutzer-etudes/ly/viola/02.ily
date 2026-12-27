\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 7–8 页。

"viola-02-bowings" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." f'16\tenuto a'\tenuto c''\tenuto bes'\tenuto a'\tenuto bes'\tenuto g'\tenuto a'\tenuto f'\tenuto a'\tenuto c''\tenuto bes'\tenuto a'\tenuto bes'\tenuto g'\tenuto a'\tenuto \bar "||"
  \mark \markup \small \bold "2." f'16\tenuto\staccato a'\tenuto\staccato c''\tenuto\staccato bes'\tenuto\staccato a'\tenuto\staccato bes'\tenuto\staccato g'\tenuto\staccato a'\tenuto\staccato f'\tenuto\staccato a'\tenuto\staccato c''\tenuto\staccato bes'\tenuto\staccato a'\tenuto\staccato bes'\tenuto\staccato g'\tenuto\staccato a'\tenuto\staccato \bar "||"
  \mark \markup \small \bold "3." f'16( a') c'' bes' a'( bes') g' a' f'( a') c'' bes' a'( bes') g' a' \bar "||"
  \mark \markup \small \bold "4." f'16 a' c''( bes') a' bes' g'( a') f' a' c''( bes') a' bes' g'( a') \bar "||"
  \mark \markup \small \bold "5." f'16 a'( c'' bes') a' bes'( g' a') f' a'( c'' bes') a' bes'( g' a') \bar "||"
  \mark \markup \small \bold "6." f'16( a' c'') bes' a'( bes' g') a' f'( a' c'') bes' a'( bes' g') a' \bar "||"
  \mark \markup \small \bold "7." f'16( a' c'' bes') a' bes' g' a' f'( a' c'' bes') a' bes' g' a' \bar "||"
  \mark \markup \small \bold "8." f'16 a' c'' bes' a'( bes' g' a') f' a' c'' bes' a'( bes' g' a') \bar "||"
  \mark \markup \small \bold "9." f'16. a'32 c''16. bes'32 a'16. bes'32 g'16. a'32 f'16. a'32 c''16. bes'32 a'16. bes'32 g'16. a'32 \bar "||"
  \mark \markup \small \bold "10." f'32 a'16. c''32 bes'16. a'32 bes'16. g'32 a'16. f'32 a'16. c''32 bes'16. a'32 bes'16. g'32 a'16. \bar "||"
  \mark \markup \small \bold "11." f'16( a' c'' bes') a'( bes' g' a') f'( a' c'' bes') a'( bes' g' a') \bar "||"
  \mark \markup \small \bold "12." f'16\staccato( a'\staccato) c''\staccato( bes'\staccato) a'\staccato( bes'\staccato) g'\staccato( a'\staccato) f'\staccato( a'\staccato) c''\staccato( bes'\staccato) a'\staccato( bes'\staccato) g'\staccato( a'\staccato) \bar "||"
  \mark \markup \small \bold "13." f'16 a'\staccato( c''\staccato bes'\staccato) a' bes'\staccato( g'\staccato a'\staccato) f' a'\staccato( c''\staccato bes'\staccato) a' bes'\staccato( g'\staccato a'\staccato) \bar "||"
  \mark \markup \small \bold "14." f'16^"··" a'^"··" c''^"··" bes'^"··" a'^"··" bes'^"··" g'^"··" a'^"··" f'^"··" a'^"··" c''^"··" bes'^"··" a'^"··" bes'^"··" g'^"··" a'^"··" \bar "||"
  \mark \markup \small \bold "15." \plainTriplets \tuplet 6/4 4 { f'16\staccato f'\staccato f'\staccato a'\staccato a'\staccato a'\staccato c''\staccato c''\staccato c''\staccato bes'\staccato bes'\staccato bes'\staccato a'\staccato a'\staccato a'\staccato bes'\staccato bes'\staccato bes'\staccato g'\staccato g'\staccato g'\staccato a'\staccato a'\staccato a'\staccato } \bar "||"
}

"viola-02" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 4/4
  \tempo "Allegro moderato"
  f'16 a' c'' bes' a' bes' g' a'^4 f' a' c'' bes' a' bes' g' a'^4 | % 1
  f'16 a' c'' bes' a' bes' g' a'^4 f' g' a'^4 g' f' g' e' f' | % 2
  d'16^0 f' a'^4 g' f' g' e' f' d'^0 f' a'^4 g' f' g' e' f' | % 3
  d'16^0 f' a'^4 g' f' g' e' f' d' e' f' e' d' e' c' d'^4 | % 4
  bes16 d'^0 f' ees' d' ees' c' d'^4 bes d' g' f' e' f' d' e' | % 5
  c'16 e' g' f' e' f' d' e' c' e' a'^4 g' f' g' e' f' | % 6
  d'16^0 f' a'^4 g' f' g' e' f' d' \hold "2" f'\startTextSpan bes' a' g' a'^4 f' g'\stopTextSpan | % 7
  e'16 \hold "3" g'\startTextSpan bes' a' g' a' f' g'\stopTextSpan e' \hold "3" g'\startTextSpan c'' bes' a' bes' g' a'\stopTextSpan | % 8
  f'16 a' c'' bes' a' bes' c'' a' d'' d' e' f' g'^1 a' bes' g' | % 9
  c''16 c' d' e' f'_\fing "(1)" g' a' f'^1 bes' bes c' d' e'_\fing "(1)" f' g' e'^1 | % 10
  a'16 a bes c' d' e' f' d' g' g a bes c'^1 d' e' c' | % 11
  f'16 f g^0 a^1 bes d' e' f' g' g a bes c' e' f' g' | % 12
  a'16 a bes c' d' f'^1 g' a' bes' bes c' d' e' g'^1 a' bes' | % 13
  c''16 c' d'^0 e'^1 f' a' bes' c'' d'' d' e' f' g' bes' c'' d'' | % 14
  e''16 e' f' g' a' c''^1 d'' e'' f'' f' g' a' bes' d''^1 e'' f'' | % 15
  g''16 g' a' bes' c'' c' c'' bes' a' f'^1 g' a' bes' bes bes' a' | % 16
  g'16 e'^1 f' g' a' a a' g' f' d'^0 e' f' g' g g' f' | % 17
  e'16 c' d' e' f' g' a' f' bes'^3 g' a' bes' c'' c' d'^0 e' | % 18
  f'16 c'' b' c'' a' c'' g' c'' f' a'^4 g' a' f' a' e' a' | % 19
  d'16 d''_\fing "(2)" cis'' d'' bes'! d'' a' d'' g' bes' a' bes' g' bes' f' bes' | % 20
  e'16^1 e'' dis'' e'' c''! e'' bes' e'' a' c'' b' c'' a' c'' g' c'' | % 21
  f'16 a bes! c' d'_4 g a bes c'^1 c'' a' f' e' c' bes_2 g | % 22
  f16 bes a d' c' e' f' bes' a'^0 c'' a'^4 f' e' c' bes g | % 23
  f16 bes a d' c' e' f' bes' a'^0 c'' a'^4 f' e' c' bes g | % 24
  f16 a c' e' f'(^1 a') c'' f'' f'2 | % 25
  \bar "|."
}
