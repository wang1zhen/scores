\version "2.24.4"

"viola-130" = \absolute {
  \clef alto \key c \major \time 4/4
  \tempo "Allegro risoluto"
  \partial 4 g4\upbow\f | % 1
  <c g e'>4\downbow \tuplet 3/2 4 { e'8^(_\=1(\staccato^\upbow d'\staccato c')\staccato } g4\=1)\staccato^\downbow <c g e'>^\upbow_\downbow | % 2
  <c a f'>4\downbow \tuplet 3/2 4 { a8^(_\=1(\staccato^\upbow c'\staccato e')\staccato } f'4\=1)\staccato^\downbow <f c' a'>^\upbow_\downbow | % 3
  <d b g'>4\downbow \tuplet 3/2 4 { b8^(_\=1(\staccato^\upbow a\staccato g)\staccato } f'4\=1)\staccato^\downbow <f b d'>^\upbow_\downbow | % 4
  <c g e'>4\downbow \tuplet 3/2 4 { e'8^(_\=1(\staccato^\upbow d'\staccato c')\staccato } g'4\=1)^\downbow <c g>^\upbow_\downbow | % 5
  \plainTriplets <c g e'>4^\markup \italic "simile" \tuplet 3/2 4 { e'8 d' c' } g4 <c g e'> | % 6
  <c a f'>4 \tuplet 3/2 4 { a8 c' e' } f'4 <f c' a'> | % 7
  <d b g'>4 \tuplet 3/2 4 { b'8 a' g' } d'4 <g_4 b_2 f'^1> | % 8
  <c c' e'>4 \tuplet 3/2 4 { a'8 g' fis' } g'4 <c g> | % 9
  <c g e'>4 \tuplet 3/2 4 { e'8 d' c' } g4 <e c' g'> | % 10
  <f c' a'>4 \tuplet 3/2 4 { a'8 f' d' } a4 <g d' b'> | % 11
  <g e' c''>4 \tuplet 3/2 4 { c''8 e' a' } g'4 <d b> | % 12
  <e c'>4 \tuplet 3/2 4 { b8 c' g' } c''4 <c c'> | % 13
  <f c' a'>4 \tuplet 3/2 4 { a'8 bes'^1 b'^1 } c''4 <f c' a'> | % 14
  <e c' g'>4 \tuplet 3/2 4 { c''8 b' a' } g'4 <e c' g'> | % 15
  <d a f'>4 \tuplet 3/2 4 { f'8 g'^3 gis'^3 } a'4^4 <d a f'> | % 16
  <c a e'>4 \tuplet 3/2 4 { a'8 g' f' } e'4 <c a e'> | % 17
  <f a d'>4 \tuplet 3/2 4 { d'8 dis'_1 e'_1 } f'4 <d! a f'> | % 18
  <c a e'>4 \tuplet 3/2 4 { e'8 a' b' } c''4 <c a e'> | % 19
  <d b g'>4 \tuplet 3/2 4 { b'8^1 bes'^1 a' } g'4 <d c' fis'> | % 20
  <d b g'>4 \tuplet 3/2 4 { g'8 d' b } g4 <g g'> | % 21
  <c g e' c''>4 \tuplet 3/2 4 { g'8 a' b' } c''4 <g c' e'> | % 22
  <g b d'>4 \tuplet 3/2 4 { g'8 f'! e' } d'4 <g d' b'> | % 23
  <g f' d''>4 \tuplet 3/2 4 { f'8 e' f' } b'4 <g_4 b_2 f'^1> | % 24
  <e c' e'>4 \tuplet 3/2 4 { c''8 e' a' } g'4 <g g'> | % 25
  <c g e' c''>4 \tuplet 3/2 4 { g'8 a' b' } c''4 <g c' e'> | % 26
  <g b d'>4 \tuplet 3/2 4 { g'8 f' e' } d'4 <g d' b'> | % 27
  <g f' d''>4 \tuplet 3/2 4 { d''8 cis'' d'' } f''4 <g d' b'> | % 28
  <c g e' c''>4 \tuplet 3/2 4 { c''8 g' e' } c'4 <c c'> | % 29
  <c a a'>4 \tuplet 3/2 4 { gis'8^3 g'!^3 fis'^2 } f'!4^2 <a f' c''> | % 30
  <e c' g'>4 \tuplet 3/2 4 { e'8 f' fis' } g'4 <g e' c''> | % 31
  <d b_3 f'!^2>4 \tuplet 3/2 4 { d'8 dis'_1 e'_1 } f'4 <f b a'> | % 32
  <e c' g'>4 \tuplet 3/2 4 { c''8 b' a' } g'4 <c c'> | % 33
  <c a a'>4 \tuplet 3/2 4 { f'8 g'^3 gis'^3 } a'4^4 <a f' c''> | % 34
  <e c' g'>4 \tuplet 3/2 4 { e'8 f' fis' } g'4 <g e' c''> | % 35
  <d c' f'!>4 \tuplet 3/2 4 { d'8 dis' e' } f'4 <f b a'> | % 36
  <e c' g'>4 \tuplet 3/2 4 { c''8 g' f' } e'4 <c c'> | % 37
  <c a a'>4 \tuplet 3/2 4 { a'8 bes' b' } c''4 <b_3 f' a'> | % 38
  <e c' g'>4 \tuplet 3/2 4 { e'8 f' fis' } g'4 <c g e'> | % 39
  <d b_3 f'!^2>4 \tuplet 3/2 4 { a8_1 gis_1 a_1 } b4 <g! b e'> | % 40
  <c g e' c''>4 \tuplet 3/2 4 { g8_4 fis g } <f!\harmonic_3>4\fermata^"harm." g\upbow | % 41
  <c g e'>4 \tuplet 3/2 4 { e'8 d' c' } g4 <c g e'> | % 42
  <c a f'>4 \tuplet 3/2 4 { a8 c' e' } f'4 <f c' a'> | % 43
  <d b g'>4 \tuplet 3/2 4 { b8 a g } f'4 <f b d'> | % 44
  <c g e'>4 \tuplet 3/2 4 { e'8 d' c' } g'4 <c g> | % 45
  <c g e'>4 \tuplet 3/2 4 { e'8 d' c' } g4 <c g e'> | % 46
  <c a f'>4 \tuplet 3/2 4 { a8 c' e' } f'4 <f c' a'> | % 47
  <d b g'>4 \tuplet 3/2 4 { g'8 f' a } b4 <f g e'> | % 48
  <e c'>4\downbow \tuplet 3/2 4 { b8(\upbow\staccato c'\staccato g')\staccato } <c g e' c''>4\downbow r\fermata \bar "|." % 49
}
