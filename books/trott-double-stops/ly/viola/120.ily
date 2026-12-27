\version "2.24.4"

"viola-120" = \absolute {
  \clef alto \key aes \major \time 6/8
  \tempo "Moderato"
  <c' ees'>8\mf aes <c' ees'> \holdAbove "1" <c'_3 ees'>\startTextSpan c'' <c' ees'>\stopTextSpan | % 1
  \holdAbove "2" <des' f'>8\startTextSpan aes <des'_4 f'> <des' f'> des'' <des' f'>\stopTextSpan | % 2
  \holdAbove "3" <bes g'>8\startTextSpan ees <bes g'> <bes g'> des''^2 <bes g'>\stopTextSpan | % 3
  <c' aes'>8 <c' g'> <c' aes'> <ees' c''>4. | % 4
  <c' ees'>8 aes <b d'> \holdAbove "1" <c'_3 ees'>\startTextSpan ees'' <c' ees'>\stopTextSpan | % 5
  <des' f'>8 aes <c' e'> <des' f'> f'' <des' f'> | % 6
  <bes g'>8 <g' ees''> <f' des''> <bes f'> <bes g'> <ees' c''> | % 7
  <c' aes'>8 g aes aes'4. | % 8
  \holdAbove "3" <bes g'>8\startTextSpan ees <bes g'> <bes g'>\stopTextSpan f' <bes g'> | % 9
  \holdAbove "4" <c' aes'>8\startTextSpan ees <c' aes'> <c' aes'> c'' <c' aes'>\stopTextSpan | % 10
  <bes g'>8 ees <bes g'> <bes g'> des' <ees bes> | % 11
  <ees c'>8 <f des'> <aes f'> <c' ees'>4. | % 12
  <bes g'>8 ees <bes g'> <bes g'> f' <bes g'> | % 13
  <c' aes'>8 ees <c' aes'> <c' aes'> c'' <c' aes'> | % 14
  <bes g'>8 ees <bes g'> <ees' ees''> <aes aes'> <g g'> | % 15
  <des des'>8 <g g'> <aes f'> <c' ees'>4. | % 16
  <bes g'>8 ees <bes g'> <bes g'> ees'' <c' ees'> | % 17
  <c' aes'>8 ees <c' aes'> <c' aes'> ees'' <g ees'> | % 18
  <bes g'>8 ees <bes g'> <bes g'> ees'' <c' ees'> | % 19
  <c' aes'>8 ees <c' aes'> <c' aes'> ees'' <ees' c''> | % 20
  <f' des''>8 g <f' des''> <ees' c''> g <g' ees''> | % 21
  <c' aes'>8 d ees <c aes>4. \bar "|." % 22
}
