\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 10 页。

"viola-05-bowings" = \absolute {
  \clef alto \key aes \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." \tuplet 3/2 4 { c''8\tenuto ees''\tenuto des''\tenuto c''\tenuto bes'\tenuto aes'\tenuto g'\tenuto bes'\tenuto aes'\tenuto g'\tenuto f'\tenuto ees'\tenuto } \plainTriplets \bar "||"
  \mark \markup \small \bold "2." \tuplet 3/2 4 { c''8.\staccato ees''16\staccato des''8\staccato c''8.\staccato bes'16\staccato aes'8\staccato g'8.\staccato bes'16\staccato aes'8\staccato g'8.\staccato f'16\staccato ees'8\staccato } \bar "||"
  \mark \markup \small \bold "3." \tuplet 3/2 4 { c''8( ees'') des''\staccato c''\staccato bes'\staccato aes'\staccato g'( bes') aes'\staccato g'\staccato f'\staccato ees'\staccato } \bar "||"
  \mark \markup \small \bold "4." \tuplet 3/2 4 { c''8(\=1( ees'' des'') c''( bes' aes')\=1) g'(\=1( bes' aes') g'( f' ees')\=1) } \bar "||"
  \mark \markup \small \bold "5." \tuplet 3/2 4 { c''8( ees'') des''\staccato c''( bes') aes'\staccato g'( bes') aes'\staccato g'( f') ees'\staccato } \bar "||"
  \mark \markup \small \bold "6." \tuplet 3/2 4 { c''8( ees'' des'') c''\tenuto bes'\tenuto aes'\tenuto g'( bes' aes') g'\tenuto f'\tenuto ees'\tenuto } \bar "||"
  \mark \markup \small \bold "7." \tuplet 3/2 4 { c''8( ees'' des'') c''\staccato( bes'\staccato aes'\staccato) g'( bes' aes') g'\staccato( f'\staccato ees'\staccato) } \bar "||"
  \mark \markup \small \bold "8." \tuplet 3/2 4 { c''8\tenuto ees''\tenuto des''( c'') bes'\tenuto aes'\tenuto g'\tenuto bes'\tenuto aes'( g') f'\tenuto ees'\tenuto } \bar "||"
  \mark \markup \small \bold "9." \tuplet 3/2 4 { c''8\staccato ees''( des'') c''( bes') aes'\staccato g'\staccato bes'( aes') g'( f') ees'\staccato } \bar "||"
}

"viola-05" = \absolute {
  \clef alto \key aes \major \numericTimeSignature \time 4/4
  \tempo "Allegro moderato"
  \tuplet 3/2 4 { c''8 ees'' des'' c'' bes' aes' g' bes' aes' g' f' ees' } \plainTriplets | % 1
  \tuplet 3/2 4 { aes'8 c'' bes' aes' g' f' e' g' f' e' d'^0 c' } | % 2
  \tuplet 3/2 4 { f'8 aes' g' f' ees'! des'! c' ees' des' c' bes aes } | % 3
  \tuplet 3/2 4 { des'8 f' ees' des' c' bes aes c' bes aes g f } | % 4
  \tuplet 3/2 4 { ees8 f g aes bes c' des' ees' f' g' aes' bes' } | % 5
  \tuplet 3/2 4 { c''8 ees'' des'' c'' des'' bes' aes' g' f' ees' d' f' } | % 6
  \tuplet 3/2 4 { ees'8 g' bes' des''! c'' bes' aes' g' f' ees' f' des' } | % 7
  \tuplet 3/2 4 { c'8 des' ees' des' c' bes aes g f ees d f } | % 8
  \tuplet 3/2 4 { ees8 g_0 aes bes c' d'^0 ees' d' c' bes aes g } | % 9
  \tuplet 3/2 4 { f8 aes bes c' d'^0 ees' f' ees' d' c' bes aes } | % 10
  \tuplet 3/2 4 { g8 bes c' des'! ees' f' g' f' ees' des' c' bes } | % 11
  \tuplet 3/2 4 { aes8 c' des' ees' f' g' aes' c' des' ees' f' ges' } | % 12
  \tuplet 3/2 4 { f'8 des' ees' f' g'! a'^0 bes' d' ees' f' g' aes' } | % 13
  \tuplet 3/2 4 { g'8 ees' f' g' aes' b' c'' e' f' g' aes' bes' } | % 14
  \tuplet 3/2 4 { aes'8 bes' c'' des''! bes' aes' g' aes' bes' c'' aes' g' } | % 15
  \tuplet 3/2 4 { f'8 g' aes' bes' g' f' ees' f' g' aes' bes' c'' } | % 16
  \tuplet 3/2 4 { des''8 c'' bes' aes' g' f' ees' f' ees' des' c' bes } | % 17
  \tuplet 3/2 4 { aes8 bes c' des' ees' f' g' aes' bes' c'' des'' ees'' } | % 18
  \tuplet 3/2 4 { des''8 c'' bes' aes' g' f' ees' des' c' bes aes g } | % 19
  \tuplet 3/2 4 { aes8 bes c' des' ees' f' g' aes' bes' c'' des'' ees'' } | % 20
  \tuplet 3/2 4 { des''8 c'' bes' aes' g' f' ees' des' c' bes aes g } | % 21
  \tuplet 3/2 4 { aes8 c' des' ees' f' g' aes' ees' f' g' aes' bes' } | % 22
  \tuplet 3/2 4 { c''8 ees'' des'' c'' bes' aes' g' f' ees' des' c' bes } | % 23
  aes1 | % 24
  \bar "|."
}
