\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 35 页

"viola-56" = \absolute {
  \clef alto \key c \minor \numericTimeSignature \time 2/2 \partial 2
  \tuplet 3/2 4 { g'8[(\upbow\mp f' g'] aes'[ g' f']) } | % 0
  \plainTriplets g'4~( \tuplet 3/2 4 { g'8[ f' ees']) d'[( ees' f'] ees'[ d' c']) } | % 1
  \tuplet 3/2 4 { b8[(\> c' d']\!) g[\p b d'] g'[( f' g'] aes'[ g' f']) } | % 2
  \tuplet 3/2 4 { g'8[( f' ees'] d'[ ees' f']) ees'[( d' c'] b[ c' d']) } | % 3
  \barLength 1/2 c'4 c \bar ":|.|:" % 4
  \continueBar \partial 2 \tuplet 3/2 4 { ees'8[( d' ees'] f'[ ees' d']) } | % 5
  \barLength 2/2 ees'4~( \tuplet 3/2 4 { ees'8[ f' g']) aes'[( g' f'] g'[ f' ees']) } | % 6
  \tuplet 3/2 4 { d'8[( ees' f']) bes[ d' f'] bes'[( a' bes'] c''[ bes' a']) } | % 7
  \tuplet 3/2 4 { bes'8[(^4 a' g'] ees''[ d'' c'']) bes'[( a' g'] fis'[ g' a']) } | % 8
  g'4\> g\! \tuplet 3/2 4 { g'8[(^3\mp f'! g'] aes'![ g' f']) } | % 9
  g'4~( \tuplet 3/2 4 { g'8[ f' ees']) d'[( ees' f'] ees'[ d' c']) } | % 10
  \tuplet 3/2 4 { b8[(\> c' d']\!) g[\p b d'] g'[( f' g'] aes'[ g' f']) } | % 11
  \tuplet 3/2 4 { g'8[( f' ees'] d'[ ees' f']) ees'[( d' c'] b[ c' d']) } | % 12
  \tuplet 3/2 4 { c'8[\< g_4 ees]\! c[_( ees g]^0) c'[( ees' g'] c''[ d'' b']) } | % 13
  c''4\mp^1~( \tuplet 3/2 4 { c''8[ bes'! aes']) g'[( aes' bes'] aes'[ g' f']) } | % 14
  \tuplet 3/2 4 { e'8[(^1 f' g']) c'[( d' e']) f'[( e' f'] g'[ f' e'] } | % 15
  \tuplet 3/2 4 { f'8)^1 ees'![(^4 des'] c'[ des' ees'] des') e'[(^1 f'] g'[ f' e'] } | % 16
  \tuplet 3/2 4 { f'8) c'[_( bes] a[ bes c'] bes) e'[(_\markup \italic "poco cresc." f'] g'[ f' e']) } | % 17
  \tuplet 3/2 4 { b8\upbow^3 f'[(^2 g'] aes'![ g' f']) c''[( bes'! aes'] g'[ f' e']) } | % 18
  \tuplet 3/2 4 { f'8[( g' aes'] g'[ aes' f']) b'[( c'' d''] c''[ d'' b']) } | % 19
  \tuplet 3/2 4 { c''8[( bes'! aes'] g'[ f' ees'?]) aes'[( g' f'] ees'[ d' c']) } | % 20
  \tuplet 3/2 4 { b8[(\> c' d']\!) g[\p b d'] g'[( f' g'] aes'[ g' f']) } | % 21
  \tuplet 3/2 4 { g'8[( f' ees'] d'[ ees' f']) ees'[( d' c'] b[ c' d']) } | % 22
  \barLength 1/2 c'4 c_\markup \italic "D.C. Gavotta I" \bar ":|." % 23
}
