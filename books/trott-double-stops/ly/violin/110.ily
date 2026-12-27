\version "2.24.4"

"violin-110" = \absolute {
  \clef treble \key g \major \time 4/4
  \tempo "Scherzando"
  \partial 4 \tuplet 3/2 4 { d'8(\staccato\f\upbow e'\staccato fis')\staccato } | % 1
  <b g'>4 \tuplet 3/2 4 { d'8(\staccato e'\staccato fis')\staccato } <b g'>4 \tuplet 3/2 4 { d'8(\staccato e'\staccato fis')\staccato } | % 2
  \plainTriplets \holdAbove "3" <b g'>4\startTextSpan g'' <b g'>\stopTextSpan \tuplet 3/2 4 { b'8(\staccato a'\staccato g')\staccato } | % 3
  \hold "2" <fis' a'>4\startTextSpan \tuplet 3/2 4 { b'8(\staccato a'\staccato g')\staccato } <fis' a'>4 \tuplet 3/2 4 { b'8(\staccato a'\staccato g')\staccato } | % 4
  <fis' a'>4 a'' <fis' a'>\stopTextSpan \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } | % 5
  <d' b'>4 \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } <d' b'>4 \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } | % 6
  \holdAbove "1" <g'_3 b'>4\startTextSpan b'' <g' b'>\stopTextSpan \tuplet 3/2 4 { g''8(\staccato fis''\staccato e'')\staccato } | % 7
  <d' d''>4 \tuplet 3/2 4 { d''8(\staccato c''\staccato b')\staccato } <fis' a'>4 \tuplet 3/2 4 { a'8(\staccato b'\staccato c'')\staccato } | % 8
  \holdAbove "1" <d' b'>4\startTextSpan g <d' b'>\stopTextSpan \tuplet 3/2 4 { d'8(\staccato e'\staccato fis')\staccato } | % 9
  <b g'>4 \tuplet 3/2 4 { d'8(\staccato e'\staccato fis')\staccato } <b g'>4 \tuplet 3/2 4 { d'8(\staccato e'\staccato fis')\staccato } | % 10
  \holdAbove "3" <b g'>4\startTextSpan g'' <b g'>\stopTextSpan \tuplet 3/2 4 { b'8(\staccato a'\staccato g')\staccato } | % 11
  \hold "2" <fis' a'>4\startTextSpan \tuplet 3/2 4 { b'8(\staccato a'\staccato g')\staccato } <fis' a'>4 \tuplet 3/2 4 { b'8(\staccato a'\staccato g')\staccato } | % 12
  <fis' a'>4 a'' <fis' a'>\stopTextSpan \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } | % 13
  <d' b'>4 \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } <d' b'>4 \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } | % 14
  \holdAbove "1" <g'_3 b'>4\startTextSpan b'' <g' b'>\stopTextSpan \tuplet 3/2 4 { g''8(\staccato fis''\staccato e'')\staccato } | % 15
  <d' d''>4 \tuplet 3/2 4 { d''8(\staccato c''\staccato b')\staccato } <fis' a'>4 \tuplet 3/2 4 { a'8(\staccato d''\staccato fis')\staccato } | % 16
  <g g'>4 <g g'>8.( <g g'>16\staccato) <g g'>4 <b_3 f'!^2> \bar "||" % 17
  \key c \major <c' e'>4 \tuplet 3/2 4 { e'8(\staccato g'\staccato b')\staccato } <e' c''>4 \tuplet 3/2 4 { e'8(\staccato g'\staccato b')\staccato } | % 18
  <e' c''>4 \tuplet 3/2 4 { c''8(\staccato b'\staccato c'')\staccato } <e' e''>4 <e' c''> | % 19
  <f' b'>4 \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } <d' b'>4 \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } | % 20
  <d' b'>4 \tuplet 3/2 4 { b'8(\staccato d''\staccato f'')\staccato } <a' a''>4 <d' b'> | % 21
  <e' c''>4 \tuplet 3/2 4 { c''8(\staccato d''\staccato b')\staccato } <e' c''>4 \tuplet 3/2 4 { c''8(\staccato d''\staccato b')\staccato } | % 22
  <e' c''>4 \tuplet 3/2 4 { c'''8(\staccato g''\staccato e'')\staccato } <e' c''>4 \tuplet 3/2 4 { g''8(\staccato e''\staccato c'')\staccato } | % 23
  <d' b'>4 \tuplet 3/2 4 { f''8(\staccato d''\staccato b')\staccato } <b g'>4 \tuplet 3/2 4 { g'8(\staccato a'\staccato b')\staccato } | % 24
  \holdAbove "2" <e'_1 c''>4\startTextSpan c''' <e' c''>\stopTextSpan \tuplet 3/2 4 { d'8(\staccato\upbow e'\staccato fis')\staccato } \bar "||" % 25
  \key g \major <b g'>4 \tuplet 3/2 4 { d'8(\staccato e'\staccato fis')\staccato } <b g'>4 \tuplet 3/2 4 { d'8(\staccato e'\staccato fis')\staccato } | % 26
  <b g'>4 g'' <b g'> \tuplet 3/2 4 { b'8(\staccato a'\staccato g')\staccato } | % 27
  <fis' a'>4 \tuplet 3/2 4 { b'8(\staccato a'\staccato g')\staccato } <fis' a'>4 \tuplet 3/2 4 { b'8(\staccato a'\staccato g')\staccato } | % 28
  <fis' a'>4 a'' <fis' a'> \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } | % 29
  <d' b'>4 \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } <d' b'>4 \tuplet 3/2 4 { b'8(\staccato c''\staccato a')\staccato } | % 30
  <g' b'>4 b'' <g' b'> \tuplet 3/2 4 { g''8(\staccato fis''\staccato e'')\staccato } | % 31
  <d' d''>4 \tuplet 3/2 4 { d''8(\staccato c''\staccato b')\staccato } <fis' a'>4 \tuplet 3/2 4 { a'8(\staccato d''\staccato fis')\staccato } | % 32
  <g g'>4 <g g'>8.( <g g'>16)\staccato <g g'>4 r \bar "|." % 33
}
