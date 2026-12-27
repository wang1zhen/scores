\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 26 页。

"viola-15-bowings" = \absolute {
  \clef alto \key ees \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." \tupletDown ees'4 \tuplet 5/4 4 { f'16 g' f' ees' f' } ees'4 \tuplet 5/4 4 { f'16 g' f' ees' f' } \tupletNeutral \bar "||"
  \mark \markup \small \bold "2." \tupletDown ees'4 \tuplet 7/4 4 { f'16 g' f' g' f' ees' f' } ees'4 \tuplet 7/4 4 { f'16 g' f' g' f' ees' f' } \tupletNeutral \bar "||"
  \mark \markup \small \bold "3." \tupletDown ees'4 f'32 g' f' g' \tuplet 5/4 8 { f' g' f' ees' f' } ees'4 f'32 g' f' g' \tuplet 5/4 8 { f' g' f' ees' f' } \tupletNeutral \bar "||"
}

"viola-15" = \absolute {
  \clef alto \key ees \major \numericTimeSignature \time 4/4
  \tempo "Allegro non troppo"
  ees'8[\staccato\tenuto\mf f'(^\trill_\markup \italic "marcato" \grace { ees'32 f') } ees'8\staccato\tenuto g'](^\trill \grace { f'32 g') } f'8[\staccato\tenuto g'(^\trill \grace { f'32 g') } f'8\staccato\tenuto \afterGrace aes'8](^\trill_2 { g'32 aes') } | % 1
  g'8[^\markup \italic "simile" aes'(^\trill \grace { g'32 aes') } g'8 bes'](^\trill_2 \grace { aes'32 bes') } aes'8[ bes'(^\trill \grace { aes'32 bes') } aes'8 \afterGrace c''8](^\trill_2^"A" { bes'32 c'') } | % 2
  bes'8[ ees''(^\trill_2 \grace { d''32 ees'') } bes'8 aes'](^\trill \grace { g'32 aes') } g'8[ bes'(^\trill \grace { aes'32 bes') } g'8 \afterGrace f'8](^\trill { ees'32 f') } | % 3
  ees'8[ f'(^\trill \grace { ees'32 f') } g'8 aes'](^\trill_2 \grace { g'32 aes') } bes'8[ c''(^\trill_2^"A" \grace { bes'32 c'') } d''8 \afterGrace ees''8](^\trill_2 { d''32 ees'') } | % 4
  f''8[ g'(^\trill_2 \grace { f'32 g') } f'8 aes'](^\trill_2 \grace { g'32 aes') } g'8[ aes'(^\trill \grace { g'32 aes') } g'8 \afterGrace bes'8](^\trill_2 { aes'32 bes') } | % 5
  aes'8[ bes'(^\trill \grace { aes'32 bes') } aes'8 c''](^\trill_2^"A" \grace { bes'32 c'') } bes'8[ c''(^\trill \grace { bes'32 c'') } bes'8 \afterGrace des''8](^\trill_2 { c''32 des'') } | % 6
  c''8[ f''(^\trill_3 \grace { e''32 f'') } c''8 bes'](^\trill \grace { aes'32 bes') } aes'8[ c''(^\trillFlat^"A" \grace { bes'32 c'') } aes'8 \afterGrace g'8](^\trill { f'32 g') } | % 7
  f'8[ g'(^\trill \grace { f'32 g') } aes'8 f'](^\trill \grace { ees'32 f') } d'8[ c'(^\trill \grace { bes32 c') } bes8 \afterGrace aes8](^\trill { g32 aes) } | % 8
  g8[ bes(^\trill \grace { a32 bes) } ees'8 bes](^\trill \grace { a32 bes) } g'8[ bes(^\trill \grace { a32 bes) } bes'8_4 \afterGrace bes8](^\trill_2 { a32 bes) } | % 9
  g8[ bes(^\trill \grace { a32 bes) } f8 bes](^\trill \grace { a32 bes) } ees8[ bes(^\trill \grace { a32 bes) } g8 \afterGrace bes8](^\trill { a32 bes) } | % 10
  f8[ bes(^\trill \grace { a32 bes) } d'8 bes](^\trill \grace { a32 bes) } g'8[ bes(^\trill \grace { a32 bes) } aes'!8 \afterGrace bes8](^\trill { a!32 bes) } | % 11
  f'8[ bes(^\trill \grace { a32 bes) } ees'8 bes](^\trill \grace { a32 bes) } d'8[ bes(^\trill \grace { a32 bes) } aes'!8 \afterGrace bes8](^\trill { a32 bes) } | % 12
  g'8[ bes'(^\trill_2^"D" \grace { a'32 bes') } ees''8 bes'](^\trill \grace { a'32 bes') } g''8[ bes'(^\trill \grace { a'32 bes') } bes''8^4 \afterGrace bes'8](^\trill { a'32 bes') } | % 13
  g''8[ bes'(^\trill \grace { a'32 bes') } f''8 bes'](^\trill \grace { a'32 bes') } ees''8[ bes'(^\trill \grace { a'32 bes') } g''8 \afterGrace bes'8](^\trill { a'32 bes') } | % 14
  f'8[ bes'(^\trill \grace { a'32 bes') } d''8 bes'](^\trill \grace { a'32 bes') } f''8[ bes'(^\trill \grace { a'32 bes') } aes''!8^4 \afterGrace bes'8](^\trill { a'!32 bes') } | % 15
  f''8[ bes'(^\trill \grace { a'32 bes') } ees''8 bes'](^\trill \grace { a'32 bes') } d''8[ bes'(^\trill \grace { a'32 bes') } aes''!8^4 \afterGrace bes'8](^\trill { a'!32 bes') } | % 16
  g'8[^4 bes'(^\trill \grace { a'32 bes') } ees''8 bes'](^\trill \grace { a'32 bes') } g''8[ bes'(^\trill \grace { a'32 bes') } bes''8^4 \afterGrace bes'8](^\trill { a'!32 bes') } | % 17
  c''8[ aes'!(^\trill_2 \grace { g'32 aes') } ees'8 aes'](^\trill \grace { g'32 aes') } c'8[ aes'(^\trill \grace { g'32 aes') } aes8 \afterGrace g8](^\trill { f32 g) } | % 18
  f8[ aes'(^\trill \grace { g'32 aes') } d''8 aes'](^\trill \grace { g'32 aes') } f''8[ aes'(^\trill \grace { g'32 aes') } aes''8^4 \afterGrace aes'8](^\trill { g'32 aes') } | % 19
  bes'8[ g'(^\trill_2 \grace { fis'32 g') } d'8^3 g'](^\trill \grace { fis'32 g') } bes8[ g'(^\trill \grace { fis'32 g') } g8 \afterGrace f!8](^\trill { ees32 f) } | % 20
  ees8[ g'(^\trillFlat \grace { fis'32 g') } c''8 g'](^\trill \grace { fis'32 g') } ees''8[ g'(^\trill \grace { fis'32 g') } g''8^4 \afterGrace g'8](^\trill { fis'32 g') } | % 21
  aes'8[ f'(^\trill_2 \grace { e'32 f') } c'8 f'](^\trill \grace { e'32 f') } aes8[ f'](^\trill \grace { e'32 f') } f8[ \afterGrace ees!8](^\trill { d32 ees) } | % 22
  d8[ f'](^\trill \grace { e'32 f') } bes'8[ f'](^\trill \grace { e'32 f') } d''8[ f'(^\trill \grace { e'32 f') } f''8^4 \afterGrace f'8](^\trill_2 { e'32 f') } | % 23
  g'8[ bes(^\trill \grace { a32 bes) } ees'8 bes](^\trill \grace { a32 bes) } d'8[^4 bes(^\trill \grace { a32 bes) } aes'!8 \afterGrace bes8](^\trill { a!32 bes) } | % 24
  g'8[ bes(^\trill \grace { aes32 bes) } ees'8 bes](^\trill \grace { aes32 bes) } d'8[ bes(^\trill \grace { aes32 bes) } aes'!8 \afterGrace bes8](^\trill { a32 bes) } | % 25
  g'8[ bes(^\trill \grace { a32 bes) } c'8 aes!](^\trill \grace { g32 aes) } bes8[ g(^\trill_2 \grace { f32 g) } aes8 \afterGrace f8](^\trill_2 { ees32 f) } | % 26
  g8( ees) aes g \afterGrace f2(\trill { ees16 g f) } | % 27
  ees8[ g(^\trill_2 \grace { f32 g) } aes8 bes](^\trill_2^"G" \grace { a32 bes) } c'8[ d'(^\trill_2 \grace { c'32 d') } ees'8 \afterGrace f'8](^\trill_2^"D" { ees'32 f') } | % 28
  g'8[ bes(^\trill \grace { a32 bes) } c'8 d'](^\trill_2 \grace { c'32 d') } ees'8[ f'(^\trill_2 \grace { ees'32 f') } g'8 \afterGrace aes'!8](^\trill_2 { g'32 aes') } | % 29
  bes'8[ ees'(^\trill_1 \grace { d'32 ees') } f'8 g'](^\trill \grace { f'32 g') } aes'8[ bes'(^\trill \grace { a'32 bes') } c''8 \afterGrace d''8](^\trill { c''32 d'') } | % 30
  ees''8\staccato\accent d''16\staccato( c''\staccato bes'\staccato aes'\staccato g'\staccato f'\staccato) ees'8\staccato\accent d'16\staccato( c'\staccato bes\staccato aes\staccato g\staccato f\staccato) | % 31
  ees1 \bar "|." % 32
}
