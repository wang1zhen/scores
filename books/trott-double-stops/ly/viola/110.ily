\version "2.24.4"

"viola-110" = \absolute {
  \clef alto \key c \major \time 4/4
  \tempo "Scherzando"
  \partial 4 \tuplet 3/2 4 { g8(\staccato\f\upbow a\staccato b)\staccato } | % 1
  <e c'>4 \tuplet 3/2 4 { g8(\staccato a\staccato b)\staccato } <e c'>4 \tuplet 3/2 4 { g8(\staccato a\staccato b)\staccato } | % 2
  \plainTriplets \holdAbove "3" <e c'>4\startTextSpan c'' <e c'>\stopTextSpan \tuplet 3/2 4 { e'8(\staccato d'\staccato c')\staccato } | % 3
  \hold "2" <b d'>4\startTextSpan \tuplet 3/2 4 { e'8(\staccato d'\staccato c')\staccato } <b d'>4 \tuplet 3/2 4 { e'8(\staccato d'\staccato c')\staccato } | % 4
  <b d'>4 d'' <b d'>\stopTextSpan \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } | % 5
  <g e'>4 \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } <g e'>4 \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } | % 6
  \holdAbove "1" <c'_3 e'>4\startTextSpan e'' <c' e'>\stopTextSpan \tuplet 3/2 4 { c''8(\staccato b'\staccato a')\staccato } | % 7
  <g g'>4 \tuplet 3/2 4 { g'8(\staccato f'\staccato e')\staccato } <b d'>4 \tuplet 3/2 4 { d'8(\staccato e'\staccato f')\staccato } | % 8
  \holdAbove "1" <g e'>4\startTextSpan c <g e'>\stopTextSpan \tuplet 3/2 4 { g8(\staccato a\staccato b)\staccato } | % 9
  <e c'>4 \tuplet 3/2 4 { g8(\staccato a\staccato b)\staccato } <e c'>4 \tuplet 3/2 4 { g8(\staccato a\staccato b)\staccato } | % 10
  \holdAbove "3" <e c'>4\startTextSpan c'' <e c'>\stopTextSpan \tuplet 3/2 4 { e'8(\staccato d'\staccato c')\staccato } | % 11
  \hold "2" <b d'>4\startTextSpan \tuplet 3/2 4 { e'8(\staccato d'\staccato c')\staccato } <b d'>4 \tuplet 3/2 4 { e'8(\staccato d'\staccato c')\staccato } | % 12
  <b d'>4 d'' <b d'>\stopTextSpan \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } | % 13
  <g e'>4 \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } <g e'>4 \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } | % 14
  \holdAbove "1" <c'_3 e'>4\startTextSpan e'' <c' e'>\stopTextSpan \tuplet 3/2 4 { c''8(\staccato b'\staccato a')\staccato } | % 15
  <g g'>4 \tuplet 3/2 4 { g'8(\staccato f'\staccato e')\staccato } <b d'>4 \tuplet 3/2 4 { d'8(\staccato g'\staccato b)\staccato } | % 16
  <c c'>4 <c c'>8.( <c c'>16\staccato) <c c'>4 <e_3 bes!^2> \bar "||" % 17
  \key f \major <f a>4 \tuplet 3/2 4 { a8(\staccato c'\staccato e')\staccato } <a f'>4 \tuplet 3/2 4 { a8(\staccato c'\staccato e')\staccato } | % 18
  <a f'>4 \tuplet 3/2 4 { f'8(\staccato e'\staccato f')\staccato } <a a'>4 <a f'> | % 19
  <bes e'>4 \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } <g e'>4 \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } | % 20
  <g e'>4 \tuplet 3/2 4 { e'8(\staccato g'\staccato bes')\staccato } <d' d''>4 <g e'> | % 21
  <a f'>4 \tuplet 3/2 4 { f'8(\staccato g'\staccato e')\staccato } <a f'>4 \tuplet 3/2 4 { f'8(\staccato g'\staccato e')\staccato } | % 22
  <a f'>4 \tuplet 3/2 4 { f''8(\staccato c''\staccato a')\staccato } <a f'>4 \tuplet 3/2 4 { c''8(\staccato a'\staccato f')\staccato } | % 23
  <g e'>4 \tuplet 3/2 4 { bes'8(\staccato g'\staccato e')\staccato } <e c'>4 \tuplet 3/2 4 { c'8(\staccato d'\staccato e')\staccato } | % 24
  \holdAbove "2" <a_1 f'>4\startTextSpan f'' <a f'>\stopTextSpan \tuplet 3/2 4 { g8(\staccato\upbow a\staccato b)\staccato } \bar "||" % 25
  \key c \major <e c'>4 \tuplet 3/2 4 { g8(\staccato a\staccato b)\staccato } <e c'>4 \tuplet 3/2 4 { g8(\staccato a\staccato b)\staccato } | % 26
  <e c'>4 c'' <e c'> \tuplet 3/2 4 { e'8(\staccato d'\staccato c')\staccato } | % 27
  <b d'>4 \tuplet 3/2 4 { e'8(\staccato d'\staccato c')\staccato } <b d'>4 \tuplet 3/2 4 { e'8(\staccato d'\staccato c')\staccato } | % 28
  <b d'>4 d'' <b d'> \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } | % 29
  <g e'>4 \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } <g e'>4 \tuplet 3/2 4 { e'8(\staccato f'\staccato d')\staccato } | % 30
  <c' e'>4 e'' <c' e'> \tuplet 3/2 4 { c''8(\staccato b'\staccato a')\staccato } | % 31
  <g g'>4 \tuplet 3/2 4 { g'8(\staccato f'\staccato e')\staccato } <b d'>4 \tuplet 3/2 4 { d'8(\staccato g'\staccato b)\staccato } | % 32
  <c c'>4 <c c'>8.( <c c'>16)\staccato <c c'>4 r \bar "|." % 33
}
