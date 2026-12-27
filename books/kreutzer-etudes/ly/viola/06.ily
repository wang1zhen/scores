\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 11 页。

"viola-06-bowings" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." \tuplet 3/2 4 { f8\tenuto c\tenuto a\tenuto f\tenuto c'\tenuto a\tenuto f'\tenuto c'\tenuto a'\tenuto f'\tenuto c''\tenuto a'\tenuto } \bar "||"
  \mark \markup \small \bold "2." f4^\tenuto_"–" c8^\staccato_\tenuto^( a^\staccato_\tenuto) f4^\tenuto_"–" c'8^\staccato_\tenuto^( a^\staccato_\tenuto) \bar "||"
  \mark \markup \small \bold "3." \tuplet 3/2 4 { f8( c a) f( c' a) f'( c' a') f'( c'' a') } \bar "||"
  \mark \markup \small \bold "4." \plainTriplets \tuplet 3/2 4 { f8( c) a\staccato\tenuto f\staccato\tenuto c'\staccato\tenuto a\staccato\tenuto f'( c') a'\staccato\tenuto f'\staccato\tenuto c''\staccato\tenuto a'\staccato\tenuto } \bar "||"
  \mark \markup \small \bold "5." \tuplet 3/2 4 { f8\staccato( c\staccato) a\staccato( f\staccato) c'\staccato( a\staccato) f'\staccato( c'\staccato) a'\staccato( f'\staccato) c''\staccato( a'\staccato) } \bar "||"
  \mark \markup \small \bold "6." \tuplet 3/2 4 { f8.\staccato( c16\staccato) a8\staccato f8.\staccato( c'16\staccato) a8\staccato f'8.\staccato( c'16\staccato) a'8\staccato f'8.\staccato( c''16\staccato) a'8\staccato } \bar "||"
  \mark \markup \small \bold "7." \tuplet 3/2 4 { f8.\staccato\accent( c16\staccato) a8\staccato f8.\staccato c'16\staccato\accent( a8\staccato) f'8.\staccato\accent( c'16\staccato) a'8\staccato f'8.\staccato c''16\staccato\accent( a'8\staccato) } \bar "||"
  \mark \markup \small \bold "8." \tuplet 6/4 4 { f16\staccato f\staccato c\staccato c\staccato a\staccato a\staccato f\staccato f\staccato c'\staccato c'\staccato a\staccato a\staccato f'\staccato f'\staccato c'\staccato c'\staccato a'\staccato a'\staccato f'\staccato f'\staccato c''\staccato c''\staccato a'\staccato a'\staccato } \bar "||"
}

"viola-06" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 4/4
  \tempo "Moderato"
  \tuplet 3/2 4 { f8\staccato\accent c\staccato\accent a\staccato\accent f\staccato\accent c'\staccato\accent a\staccato\accent f'\staccato\accent c'\staccato\accent a'\staccato\accent f'\staccato\accent c''\staccato\accent a'\staccato\accent } | % 1
  \plainTriplets \tuplet 3/2 4 { f''8\staccato\accent^4 f\staccato\accent^3 g\staccato\accent^0 a\staccato\accent bes\staccato\accent b\staccato\accent c'\staccato\accent d'\staccato\accent^0 e'\staccato\accent f'\staccato\accent g'\staccato\accent a'\staccato\accent^0 } | % 2
  \tuplet 3/2 4 { bes'!8^\markup \italic "simile" \hold "3" g'\startTextSpan e'' bes' g' e'\stopTextSpan bes g e' bes g e } | % 3
  \tuplet 3/2 4 { c8 e f g_0 aes a bes g g' e' c' bes } | % 4
  \tuplet 3/2 4 { a8 f c' a f' c' a'^4 f d'^4 a f' d' } | % 5
  \tuplet 3/2 4 { bes'8^4_\fing "(1)" g^0 d'^4 bes f' d' bes'^4 g^0 e' bes g' e' } | % 6
  \tuplet 3/2 4 { c''8 a e' c' a'^4 e' c'' a f' c' a' f' } | % 7
  \tuplet 3/2 4 { d''8 bes f' d' bes' f' d'' bes g' d' bes' g' } | % 8
  \tuplet 3/2 4 { e''8 c' g' e' c'' bes' a' c'' a'^4 f' f f' } | % 9
  \tuplet 3/2 4 { e'8 c' g' e' c'' bes' a' c'' a'^4 f' f f' } | % 10
  \tuplet 3/2 4 { e'8 g' e' c'( g) e\staccato } c2 | % 11
  \tuplet 3/2 4 { c'8 c ees g_0 c' ees' g' c'' d'' ees'' c'' g' } | % 12
  \tuplet 3/2 4 { fis'8 d fis a d' fis' a' \hold "1" d''^1\startTextSpan fis'' a''\stopTextSpan^4 a'^0 c''^2 } | % 13
  \tuplet 3/2 4 { bes'8 g^0 bes d'^0 g' a' bes' c'' cis'' d'' bes' f'! } | % 14
  \tuplet 3/2 4 { e'8 c! g_4 e c' g g' e' c' g c' bes } | % 15
  \tuplet 3/2 4 { a8 f a c' f' a'^0 c'' ees'' c'' a' f' ees' } | % 16
  \tuplet 3/2 4 { d'8 d'' c'' bes' a' g' f' e'! e''! c'' a' g' } | % 17
  \tuplet 3/2 4 { f'8 f''^3 e'' d'' c'' bes' a' g' g'' e'' c'' bes' } | % 18
  \tuplet 3/2 4 { a'8^2 a''^4 g'' f'' \hold "1" e''\startTextSpan d'' c'' bes' bes''^4 g''^3 e'' d''\stopTextSpan } | % 19
  \tuplet 3/2 4 { c''8 g'^1 bes' a' f^\fing "(1"_3 g^0 a^\fing "1)" bes b c' f' e' } | % 20
  \tuplet 3/2 4 { d'8 d'' c'' bes'! a' g' c'' a' \hold "2" f'\startTextSpan bes'^4 g'^3 e'\stopTextSpan } | % 21
  \tuplet 3/2 4 { f8^\fing "(3"_2 g^0 a^1 bes^\fing "1)" c' d' e' f' g' a'^1 bes' c'' } | % 22
  \tuplet 3/2 4 { d''8 e'' f'' \clef treble g''^1 a'' bes''^1 c''' d''' e''' } f'''4\accent^4 | % 23
  \tuplet 3/2 4 { \clef alto g8_2 a bes c' d' e' f' g' a' bes'^1^"D" c'' d'' } | % 24
  \tuplet 3/2 4 { e''8 f'' g'' \clef treble a''^1 bes'' c'''^1 d''' e''' f'''^3 } g'''4\accent^4 | % 25
  \tuplet 3/2 4 { \clef alto a8_2^"C" bes c' d' e' f' g' a' bes' c''^1^"D" d'' e'' } | % 26
  \tuplet 3/2 4 { f''8 g'' a'' \clef treble bes''^1 c''' d'''^1 e''' f''' g''' } a'''4\accent^0 | % 27
  \clef alto bes2(^\trill^"G"_2 \grace { a16 bes) } c'4( c) | % 28
  \tuplet 3/2 4 { f8 c' f' a'^0 \hold "3" c''^3^"D"\startTextSpan f''^2 a'' f'' c''\stopTextSpan a'^0 f'^2 c' } | % 29
  \tuplet 3/2 4 { a8 f' a'^0 c''^2^"D" \hold "1" f''^1\startTextSpan a'' \clef treble c''' a'' f''\stopTextSpan \clef alto c'' a'^0 f'^2 } | % 30
  \tuplet 3/2 4 { c'8 a'^0 c''^2^"D" \clef treble f''^1 \hold "1" a''^1\startTextSpan c''' f''' c''' a''\stopTextSpan \clef alto f''^3^"A"( c'') a' } | % 31
  f'1 \bar "|." % 32
}
