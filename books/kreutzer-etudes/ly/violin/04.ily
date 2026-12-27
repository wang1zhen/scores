\version "2.24.4"

% 小提琴版 王振山编订，人民音乐出版社。PDF 第 17–18 页。
% 长连弓内逐音加顿音点。原书个别音漏印的点已按同类小节补齐。

"violin-04" = \absolute {
  \clef treble \key c \major \time 4/4
  \tempo "Allegro"
  c'4\accent d'16\staccato(_0 e'\staccato f'\staccato g'\staccato a'2\accent)_4 | % 1
  b4\accent c'16\staccato( d'\staccato e'\staccato fis'\staccato g'2\accent) | % 2
  a4\accent b16\staccato( c'\staccato d'\staccato e'\staccato fis'2\accent) | % 3
  g'8\accent\staccato a'16\staccato(^0 b'\staccato c''\staccato d''\staccato e''\staccato^0 fis''\staccato g''2\accent) | % 4
  \tuplet 3/2 4 { g8\accent\staccato b\staccato( d'\staccato_0 g'\staccato b'\staccato d''\staccato } f''!2\accent) | % 5
  \plainTriplets \tuplet 3/2 4 { e''8\accent\staccato_0 g''\staccato( e''\staccato c''\staccato g'\staccato e'\staccato } c'2\accent) | % 6
  \tuplet 3/2 4 { a8\accent\staccato cis'\staccato(_4 e'\staccato a'\staccato^0 cis''\staccato_3 e''\staccato^0 } g''2\accent) | % 7
  \tuplet 3/2 4 { f''8\accent\staccato a''\staccato( f''\staccato d''\staccato a'\staccato_0 f'\staccato } d'2\accent) | % 8
  g8\accent\staccato g16\staccato( a\staccato b\staccato c'\staccato d'\staccato_0 e'\staccato f'2\accent) | % 9
  e'16\accent( c') d'\staccato(_0 e'\staccato f'\staccato g'\staccato a'\staccato_0 b'\staccato c''2\accent) | % 10
  g'8\accent\staccato g'16\staccato( a'\staccato_0 b'\staccato c''\staccato d''\staccato e''\staccato^0 f''2\accent) | % 11
  e''16\accent(^3 c'') d''\staccato( e''\staccato f''\staccato g''\staccato a''\staccato b''\staccato c'''2\accent) | % 12
  bes''8\accent\staccato a''16\staccato(^3 g''\staccato f''\staccato e''\staccato^0 d''\staccato c''\staccato bes'\staccato a'\staccato_0 g'\staccato f'\staccato e'\staccato d'\staccato_0 c'\staccato bes\staccato) | % 13
  \numberedTriplets \tuplet 3/2 4 { a8\accent\staccato c'\staccato( f'\staccato a'\staccato^0 c''\staccato f''\staccato } a''2\accent) | % 14
  g''8\accent\staccato f''16\staccato( e''\staccato^0 d''\staccato c''\staccato b'!\staccato a'\staccato^0 g'\staccato f'\staccato e'\staccato d'\staccato_0 c'\staccato b\staccato a\staccato g\staccato) | % 15
  \tuplet 3/2 4 { c'8\accent\staccato e'\staccato( g'\staccato c''\staccato e''\staccato^0 g''\staccato_1 } c'''2\accent) | % 16
  a'4\accent_0 b'16\staccato( c''\staccato d''\staccato e''\staccato^0 f''2\accent) | % 17
  g'4\accent a'16\staccato(^0 b'\staccato c''\staccato d''\staccato e''2\accent)_4 | % 18
  f'4\accent g'16\staccato( a'\staccato_0 b'\staccato c''\staccato d''2\accent) | % 19
  e'8\accent\staccato fis'16\staccato( gis'\staccato a'\staccato^0 b'\staccato cis''\staccato dis''\staccato e''2\accent)_4 | % 20
  \tupletDown \tuplet 3/2 4 { gis8\accent\staccato b\staccato( d'!\staccato_0 e'\staccato gis'\staccato^4 b'\staccato } d''!2\accent) \tupletNeutral | % 21
  \plainTriplets \tuplet 3/2 4 { c''8\accent\staccato e''\staccato(^4 c''\staccato a'\staccato_0 e'\staccato c'\staccato } a2\accent) | % 22
  \tuplet 3/2 4 { a8\accent\staccato cis'\staccato(_4 e'\staccato a'\staccato^0 cis''\staccato^3 e''\staccato^0 } g''2\accent) | % 23
  \tupletDown \tuplet 3/2 4 { f''8\accent\staccato a''\staccato( f''\staccato d''\staccato a'\staccato^0 f'\staccato } d'2\accent) \tupletNeutral | % 24
  e'8\accent\staccato e'16\staccato( fis'\staccato gis'\staccato a'\staccato_0 b'\staccato c''\staccato d''2\accent) | % 25
  c''16\accent( a') b'\staccato( c''\staccato d''\staccato e''\staccato^0 fis''\staccato gis''\staccato a''2\accent) | % 26
  \numberedTriplets \tuplet 3/2 4 { f''!8\accent\staccato\f e''\staccato(^0 d''\staccato c''\staccato\f b'\staccato a'\staccato^0 gis'\staccato^4\f f'\staccato e'\staccato d'\staccato^0\f c'\staccato b\staccato) } | % 27
  \plainTriplets \tuplet 3/2 4 { a8\staccato c'\staccato( e'\staccato a'\staccato^0 c''\staccato e''\staccato^0 } a''2\accent) | % 28
  c'8\accent\staccato d'16\staccato(_0 e'\staccato f'\staccato g'\staccato a'\staccato_0 b'\staccato c''2\accent) | % 29
  d''8\accent\staccato c''16\staccato( b'\staccato a'\staccato_0 g'\staccato f'\staccato e'\staccato d'2\accent) | % 30
  e'8\accent\staccato f'16\staccato( g'\staccato a'\staccato^0 b'\staccato c''\staccato d''\staccato e''2\accent)_4 | % 31
  f''8\accent\staccato e''16\staccato(^0 d''\staccato c''\staccato b'\staccato a'\staccato^0 g'\staccato f'2\accent) | % 32
  g'8\accent\staccato a'16\staccato(_0 b'\staccato c''\staccato d''\staccato e''\staccato^0 f''\staccato g''2\accent) | % 33
  a''8\accent\staccato g''16\staccato( f''\staccato e''\staccato^0 d''\staccato c''\staccato b'\staccato a'2\accent)^0 | % 34
  \numberedTriplets \tuplet 3/2 4 { g8\accent\staccato b\staccato( d'\staccato_0 g'\staccato b'\staccato d''\staccato } f''2\accent) | % 35
  \plainTriplets \tuplet 3/2 4 { c'8\accent\staccato e'\staccato( g'\staccato c''\staccato e''\staccato^0 g''\staccato_1 } c'''2\accent)^4 | % 36
  \tuplet 3/2 4 { a8\accent\staccato cis'\staccato(_4 e'\staccato a'\staccato^0 cis''\staccato^3 e''\staccato^0 } g''2\accent) | % 37
  \tuplet 3/2 4 { d'8\accent\staccato_0 f'\staccato( a'\staccato_0 d''\staccato_1 f''\staccato a''\staccato } d'''2\accent) | % 38
  f''16\accent(_1 g'') a''\staccato( g''\staccato f''\staccato e''\staccato^0 d''\staccato c''\staccato) b'\accent( c'') d''\staccato( c''\staccato b'\staccato a'\staccato_0 g'\staccato f'\staccato) | % 39
  e'16\accent( c') d'\staccato(_0 e'\staccato f'\staccato g'\staccato a'\staccato_0 b'\staccato c''\staccato d''\staccato e''\staccato^0 f''\staccato g''4\accent) | % 40
  f''16\accent( g'') a''\staccato( g''\staccato f''\staccato e''\staccato d''\staccato c''\staccato) b'\accent( c'') d''\staccato( c''\staccato b'\staccato a'\staccato g'\staccato f'\staccato) | % 41
  e'8\accent\staccato e''16\staccato(^4 d''\staccato c''\staccato b'\staccato a'\staccato^0 g'\staccato) f'8\accent\staccato f''16\staccato( e''\staccato^0 d''\staccato c''\staccato b'\staccato a'\staccato)^0 | % 42
  g'8\accent\staccato g''16\staccato( f''\staccato e''\staccato^0 d''\staccato c''\staccato b'\staccato) a'8\accent\staccato^0 a''16\staccato( g''\staccato f''\staccato e''\staccato^0 d''\staccato c''\staccato) | % 43
  b'8\accent\staccato b''16\staccato( a''\staccato g''\staccato f''\staccato e''\staccato^0 d''\staccato c''\staccato b'\staccato a'\staccato_0 g'\staccato f'\staccato e'\staccato d'\staccato_0 c'\staccato) | % 44
  f'16\accent( g') a'\staccato(_0 b'\staccato c''\staccato d''\staccato e''\staccato_0 f''\staccato) g'\accent( a')_0 b'\staccato( c''\staccato d''\staccato e''\staccato^0 f''\staccato g''\staccato) | % 45
  c''8\accent\staccato b'16\staccato( a'\staccato_0 g'\staccato f'\staccato e'\staccato d'\staccato_0 c'2\accent) | % 46
  \bar "|."
}
