\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 43—44 页。

"viola-24-bowings" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." c8( c'16\=1( c)\=1) d8( d'16\=1( d)\=1) e8( e'16\=1( e)\=1) f8( f'16\=1( f)\=1) \bar "||"
  \mark \markup \small \bold "2." c16(\=1( c'\=1) c8) d16(\=1( d'\=1) d8) e16(\=1( e'\=1) e8) f16(\=1( f'\=1) f8) \bar "||"
  \mark \markup \small \bold "3." <c c'>8([ <d d'>)] <e e'>8([ <f f'>)] <g g'>8([ <a a'>)] <b b'>8([ <c' c''>)] \bar "||"
  \mark \markup \small \bold "4." <c c'>8.( <d d'>16) <e e'>8.( <f f'>16) <g g'>8.( <a a'>16) <b b'>8.( <c' c''>16) \bar "||"
  \mark \markup \small \bold "5." c16( c' d d') e( e' f f') g( g' a a') b( b' c' c'') \bar "|."
}

"viola-24" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 4/4
  \tempo "Allegro Moderato"
  c16(\downbow\f c') d( d') e(_1 e')_4 f(_1 f')_4 g(^0 g')^3 a(^1 a')^4 b(^1 b')^4 c'(^1 c'')^4 | % 1
  d'16(^1 d'')^4 c'(^1 c'')^4 b(^1 b')^4 a(^1 a')^4 g(_0 g')_3 f(_1 f')_4 e(_1 e')_4 d(_1 d')_4 | % 2
  e16( e') f( f') g(^0 g') a( a') b( b') c'( c'') d'(^0 d'') e'( e'') | % 3
  f'16( f'') e'( e'') d'(^0 d'') c'(^1 c'') b( b') a( a') g(^0 g') f(^1 f') | % 4
  g16( g') a( a') b( b') c'( c'') d'(^0 d'') e'( e'') f'( f'') g'( g'') | % 5
  a'16( a'') f'( f'') g'( g'') e'( e'') f'( f'') d'(^0 d'') e'( e'') c'( c'') | % 6
  d'16(^1 d'')^4 b( b') c'( c'') a( a') b( b') g(^0 g') a( a') fis( fis') | % 7
  g16(^0 g')^2 b(^1 b')^4 d'(^0 d'')^2 fis'(^1 fis'')^4 <g' g''>2 | % 8
  g16(\downbow^0 g') a( a') bes( bes') a( a') g(^0 g')^3 f( f') e( e') d( d') | % 9
  cis16(_1 cis')_4 d(_1 d')_4 e( e') f( f') g(^0 g') a( a') bes( bes') cis'!( cis'') | % 10
  d'16^0 a^1 d'^0 f' e' a e' g' f' a' f' d' cis' a g e | % 11
  d16( d') f( f') a( a') cis'( cis'') <d'_1 d''>2 | % 12
  a16(^1 a') b( b') c'( c'') b( b') a( a') g(^0 g') fis( fis') e( e') | % 13
  dis16( dis') e( e') fis( fis') g(^0 g') a( a') b( b') c'( c'') dis'!(^1^"G" dis'') | % 14
  e'16^2 b^3 e' g' fis' b^1 fis' a' g' b' g' e' dis' b a fis | % 15
  e16(^1 e')^4 g(^0 g')^2 b(^1 b')^4 dis'(^1^"G" dis'')^4 <e'_1 e''^4>2 | % 16
  c16(\downbow c') d( d') e( e') f( f') g(^0 g') a( a') b( b') c'( c'') | % 17
  g16(^0 g') a( a') b( b') c'( c'') d'(^0 d'') e'( e'') fis'( fis'') g'( g'') | % 18
  d16( d') e( e') f!( f'!) g(_0 g') a( a') b!( b'!) cis'( cis'') d'(^1 d'')^4 | % 19
  a16( a') b( b') c'!( c''!) d'(^0 d'') e'( e'') fis'( fis'') gis'( gis'') a'( a'') | % 20
  f!16( f'!) g(^0 g') a( a') bes( bes') c'( c'') d'(^0 d'') e'( e'') f'( f'') | % 21
  c'16( c'') d'(^0 d'') e'( e'') f'( f'') g'( g'') a'( a'') b'!( b''!) c''( c''') | % 22
  a'16( a'') g'( g'') f'( f'') e'( e'') d'(^0 d'') c'( c'') b( b') a( a') | % 23
  g16(^0 g')^2 b(^1 b')^4 d'(^0 d'')^2 fis'(^1 fis'')^4 <g' g''>2 | % 24
  g16(^0 g') a( a') b( b') g(^0 g')^2 c'( c'') d'(^1^"G" d'') e'(^1^"G" e'') c'( c'') | % 25
  g16(^0 g') a( a') b( b') g( g') c'(^1 c'') d'(^1 d'') e'(^1^"G" e'') c'( c'') | % 26
  a16( a') b( b') cis'( cis'') a( a') d'(^0 d'')^3 e'( e'') f'( f'') d'(^0 d'')^3 | % 27
  a16( a') b( b') cis'( cis'') a( a') d'(^0 d'')^3 e'(^1 e'')^4 f'( f'') d'(^0 d'')^2 | % 28
  b16(^1 b') c'( c'') d'(^0 d'') e'( e'') f'( f'') g'( g'') a'( a'') b'( b'') | % 29
  \clef treble c''16( c''') b'( b'') c''( c''') d''( d''') <e'' f'''>2 | % 30
  \clef alto f16(^1 f') a( a') d'(^0 d'')^2 f'( f'') g(^0 g')^2 b( b') d'( d'') g'(^1 g'')^4 | % 31
  c16(_0 c')_2 e( e') g( g') b( b') <c'_1 c''^4>2 \bar "|." % 32
}
