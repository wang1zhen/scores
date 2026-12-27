\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 9 页。
% 长连弓内逐音加顿音点。原书个别音漏印的点已按同类小节补齐。

"viola-04" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 4/4
  \tempo "Allegro"
  f4\accent\staccato\f g16\staccato(_0 a\staccato bes\staccato c'\staccato d'2\accent)^4 | % 1
  e4\accent\staccato f16\staccato( g\staccato a\staccato b\staccato c'2\accent) | % 2
  d4\accent\staccato e16\staccato( f\staccato g\staccato a\staccato b2\accent) | % 3
  c'8\accent\staccato d'16\staccato(^0 e'\staccato f'\staccato g'\staccato a'\staccato^0 b'\staccato c''2\accent) | % 4
  \tuplet 3/2 4 { c8\accent\staccato e\staccato( g\staccato_0 c'\staccato e'\staccato g'\staccato } bes'!2\accent) \plainTriplets | % 5
  \tuplet 3/2 4 { a'8\accent\staccato c''\staccato( a'\staccato f'\staccato c'\staccato a\staccato } f2\accent) | % 6
  \tuplet 3/2 4 { d8\accent\staccato fis\staccato( a\staccato d'\staccato^0 fis'\staccato a'\staccato^0 } c''2\accent) | % 7
  \tuplet 3/2 4 { bes'8\accent\staccato d''\staccato( bes'\staccato g'\staccato d'\staccato bes\staccato } g2\accent) | % 8
  c8\accent\staccato c16\staccato( d\staccato e\staccato f\staccato g\staccato a\staccato bes2\accent) | % 9
  a16\accent\staccato( f\staccato) g\staccato(_0 a\staccato bes\staccato c'\staccato d'\staccato^0 e'\staccato f'2\accent) | % 10
  c'8\accent\staccato c'16\staccato(_\fing "(2)" d'\staccato e'\staccato f'\staccato^1 g'\staccato a'\staccato bes'2\accent) | % 11
  a'16\accent\staccato( f'\staccato) g'\staccato( a'\staccato bes'\staccato c''\staccato d''\staccato e''\staccato f''2\accent) | % 12
  ees''8\accent\staccato_\fing "(4)" d''16\staccato(^3 c''\staccato bes'\staccato a'\staccato g'\staccato f'\staccato ees'\staccato d'\staccato c'\staccato bes\staccato a\staccato g\staccato f\staccato ees\staccato) | % 13
  \tuplet 3/2 4 { d8\accent\staccato f\staccato( bes\staccato d'\staccato f'\staccato bes'\staccato } d''2\accent) | % 14
  c''8\accent\staccato bes'16\staccato( a'\staccato^0 g'\staccato f'\staccato e'!\staccato d'\staccato^0 c'\staccato bes\staccato a\staccato g\staccato_0 f\staccato e\staccato d\staccato c\staccato) | % 15
  \tuplet 3/2 4 { f8\accent\staccato a\staccato( c'\staccato f'\staccato a'\staccato \holdParen "2" c''\staccato^1\startTextSpan } f''2\accent)^4\stopTextSpan | % 16
  d'4\accent\staccato^0 e'16\staccato(^1 f'\staccato g'\staccato^1 a'\staccato bes'2\accent) | % 17
  c'4\accent\staccato d'16\staccato(^0 e'\staccato^1 f'\staccato g'\staccato a'2\accent) | % 18
  bes4\accent\staccato c'16\staccato( d'\staccato e'\staccato f'\staccato g'2\accent) | % 19
  a8\accent\staccato b16\staccato( cis'\staccato d'\staccato e'\staccato fis'\staccato gis'\staccato a'2\accent) | % 20
  \tuplet 3/2 4 { cis8\accent\staccato e\staccato( g!\staccato a\staccato cis'\staccato e'\staccato } g'!2\accent) | % 21
  \tuplet 3/2 4 { f'8\accent\staccato a'\staccato(^4 f'\staccato d'\staccato a\staccato f\staccato } d2\accent) | % 22
  \tuplet 3/2 4 { d8\accent\staccato fis\staccato( a\staccato d'\staccato^0 fis'\staccato a'\staccato^0 } c''2\accent) | % 23
  \tuplet 3/2 4 { bes'8\accent\staccato d''\staccato( bes'\staccato g'\staccato d'\staccato bes\staccato } g2\accent) | % 24
  a8\accent\staccato a16\staccato( b\staccato cis'\staccato d'\staccato e'\staccato f'\staccato g'2\accent) | % 25
  f'16\accent( d') e'\staccato( f'\staccato g'\staccato a'\staccato b'\staccato cis''\staccato d''2\accent) | % 26
  \tuplet 3/2 4 { bes'!8\accent\staccato a'\staccato( g'\staccato f'\staccato\accent e'\staccato d'\staccato cis'\staccato\accent^4 bes!\staccato a\staccato g\staccato\accent f\staccato e\staccato) } | % 27
  \tuplet 3/2 4 { d8\accent\staccato f\staccato( a\staccato d'\staccato f'\staccato a'\staccato } d''2\accent) | % 28
  f8\accent\staccato g16\staccato( a\staccato bes\staccato c'\staccato d'\staccato e'\staccato f'2\accent) | % 29
  g'8\accent\staccato f'16\staccato( e'\staccato d'\staccato c'\staccato bes\staccato a\staccato g2\accent) | % 30
  a8\accent\staccato bes16\staccato( c'\staccato d'\staccato e'\staccato f'\staccato g'\staccato a'2\accent)^4 | % 31
  bes'8\accent\staccato a'16\staccato(^0 g'\staccato f'\staccato e'\staccato d'\staccato^0 c'\staccato bes2\accent) | % 32
  c'8\accent\staccato d'16\staccato( e'\staccato f'\staccato g'\staccato a'\staccato bes'\staccato c''2\accent) | % 33
  d''8\accent\staccato c''16\staccato( bes'\staccato a'\staccato g'\staccato f'\staccato e'\staccato d'2\accent) | % 34
  \tuplet 3/2 4 { c8\accent\staccato e\staccato( g\staccato c'\staccato^1 e'\staccato g'\staccato } bes'2\accent) | % 35
  \tuplet 3/2 4 { f8\accent\staccato a\staccato( c'\staccato f'\staccato a'\staccato c''\staccato } f''2\accent) | % 36
  \tuplet 3/2 4 { d8\accent\staccato fis\staccato( a\staccato d'\staccato fis'\staccato a'\staccato } c''2\accent) | % 37
  \tuplet 3/2 4 { g8\accent\staccato_0 bes\staccato( d'\staccato g'\staccato^1 bes'\staccato d''\staccato } g''2\accent) | % 38
  bes'16\accent(^1 c'') d''\staccato( c''\staccato bes'\staccato a'\staccato^0 g'\staccato f'\staccato) e'\accent( f') g'\staccato( f'\staccato e'\staccato d'\staccato^0 c'\staccato bes\staccato) | % 39
  a16\accent( f) g\staccato(_0 a\staccato bes\staccato c'\staccato d'\staccato e'\staccato f'\staccato g'\staccato a'\staccato bes'\staccato c''4\accent\staccato) | % 40
  bes'16\accent( c'') d''\staccato( c''\staccato bes'\staccato a'\staccato g'\staccato f'\staccato) e'\accent( f') g'\staccato( f'\staccato e'\staccato d'\staccato c'\staccato bes\staccato) | % 41
  a8\accent\staccato a'16\staccato(^4 g'\staccato f'\staccato e'\staccato d'\staccato c'\staccato) bes8\accent\staccato bes'16\staccato( a'\staccato g'\staccato f'\staccato e'\staccato d'\staccato) | % 42
  c'8\accent\staccato c''16\staccato( bes'\staccato a'\staccato^0 g'\staccato f'\staccato e'\staccato) d'8\accent\staccato d''16\staccato( c''\staccato bes'\staccato a'\staccato g'\staccato f'\staccato) | % 43
  e'8\accent\staccato e''16\staccato( d''\staccato c''\staccato bes'\staccato a'\staccato^0 g'\staccato f'\staccato e'\staccato d'\staccato^0 c'\staccato bes\staccato a\staccato g\staccato_0 f\staccato) | % 44
  bes16\accent(_\fing "(1" c') d'\staccato(^0 e'\staccato f'\staccato g'\staccato a'\staccato^0 bes'\staccato) c'\accent(_1 d')^4 e'\staccato( f'\staccato g'\staccato a'\staccato bes'\staccato c''\staccato) | % 45
  f'8\accent\staccato_\fing "2)" e'16\staccato( d'\staccato^0 c'\staccato bes\staccato a\staccato g\staccato_0 f2\accent) | % 46
  \bar "|."
}
