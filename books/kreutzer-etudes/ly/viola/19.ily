\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 33–34 页。

"viola-19" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 4/4
  \tempo "Moderato"
  \voiceOne
  \oneVoice \tuplet 3/2 4 { c8\f\accent g_4\accent e\accent c'\accent g\accent e'\accent c'\accent g'\accent e'\accent c''\accent g'\accent e''\accent } | % 1
  \plainTriplets \slashedGrace { d''8( } c''8.\trill b'16 \slashedGrace { b'8_3 } a'8.\trill g'16) \slashedGrace { g'8_3( } f'8.\trill e'16 \slashedGrace { e'8_3 } d'8.\trill c'16) | % 2
  \tuplet 3/2 4 { g8_0 d'_4 b g' d'^0 b'^3 \hold "1" g'\startTextSpan d''^4 b' g'\stopTextSpan d'^0 e'^1 } | % 3
  \slashedGrace { g'8_3( } f'8.\trill e'16 \slashedGrace { e'8_3 } d'8.\trill c'16) \slashedGrace { c'8_3( } b8.\trill a16 \slashedGrace { a8 } g8.\trill f16) | % 4
  \slashedGrace { f8\accent_3( } e4.\trill\sf d16 c) \slashedGrace { g8\accent( } f4.\trill\sf e16 d) | % 5
  \slashedGrace { f8\accent( } e4.\trill\sf d16 c) \slashedGrace { c'8\accent( } bes4.\trill\sf a16 g) | % 6
  \slashedGrace { bes8\accent_4( } a4.\trill\sf g16 f) \slashedGrace { c'8\accent_3( } bes4.\trill\sf a16 g) | % 7
  \slashedGrace { bes8\accent_4( } a4.\trill\sf g16 f) \slashedGrace { d'8\accent_4( } c'4.\trill^"G"\sf b!16 a) | % 8
  \slashedGrace { c'8\accent( } b4.\trill\sf a16 g) \slashedGrace { d'8\accent( } c'4.\trill\sf b16 a) | % 9
  \slashedGrace { c'8\accent( } b4.\trill\sf a16 g) \slashedGrace { g'8\accent( } f'4.\trill\sf e'16 d') | % 10
  \tuplet 3/2 4 { e'8 g''^4 e'' c'' g' e'' c'' c' d'^0 e'^1 f' g' } | % 11
  \voiceOne \slashedGrace { g'8\accent( } f'4. e'16 d') \slashedGrace { g'8\accent( } f'4. e'16 d') \oneVoice | % 12
  \tuplet 3/2 4 { e'8 g''^4 e'' c'' g' e'' c'' c' d'^0 e'^1 f' g' } | % 13
  \voiceOne \slashedGrace { g'8\accent( } f'4.\trill e'16 d') \slashedGrace { g'8\accent( } f'4.\trill e'16 d') \oneVoice | % 14
  \tuplet 3/2 4 { c'8\staccato c\staccato e\staccato g( c') e'\staccato } \slashedGrace { g'8( } \afterGrace f'2 { e'16 f') } | % 15
  \tuplet 3/2 4 { g'8\staccato e\staccato g\staccato c'^1( e') g'\staccato } \slashedGrace { b'8( } \afterGrace a'2 { g'16 a') } | % 16
  \tuplet 3/2 4 { b'8\staccato g\staccato^0 b\staccato^2 d'( g') b'\staccato } \slashedGrace { d''8( } \afterGrace c''2 { b'16 c'') } | % 17
  \tuplet 3/2 4 { d''8\staccato b\staccato d'\staccato g'^1( b') d''\staccato } \slashedGrace { f''8( } \afterGrace e''2 { d''16 e'') } | % 18
  \slashedGrace { g''8( } f''4..\sf e''16 \slashedGrace { e''8_4 } d''4..\trill\sf c''16) | % 19
  \slashedGrace { c''8_4( } b'4..\trill\sf a'16 \slashedGrace { a'8_4 } g'4..\trill\sf f'16) | % 20
  e'16(\p f' g' a'^4 g' a'^0 b' c'' d''^1 e'' f'' g'' f'' e'' d''^3 c'') | % 21
  b'16( d'' f' g' aes' f' d'^0 c' b d'_4 aes d' g \hold "4" d'\startTextSpan f d')\stopTextSpan | % 22
  e16( g_0 c' e' g' a'^0 b' c'' d''^1 e'' f'' g'' f'' e'' d''^3 c'') | % 23
  b'16( d'' f'\< g' aes' f' d'^0 c' b d'_4 aes d' g d' f d'\!) | % 24
  \slashedGrace { f8\accent( } e4.\trill\sf d16 c) \slashedGrace { g8\accent( } f4.\trill\sf e16 d) | % 25
  \slashedGrace { f8\accent( } e4.\trill\sf d16 c) \slashedGrace { g8\accent( } f4.\trill\sf e16 d) | % 26
  \slashedGrace { f8\accent( } ees4.\trill\sf d16 c) \slashedGrace { g8\accent( } f4.\trill\sf ees16 d) | % 27
  \slashedGrace { aes8\accent_4( } g4.\trill\sf f16 ees) \slashedGrace { bes8\accent_4( } aes4.\trill\sf g16 f) | % 28
  \slashedGrace { c'8\accent_3( } b!4.\trill^"G"\sf a!16 g) \slashedGrace { d'8\accent( } c'4.\trill\sf b16 a) | % 29
  \slashedGrace { ees'8\accent_4( } d'4.\trill\sf c'16 b!) \slashedGrace { f'8\accent_4( } ees'4.\trill\sf d'16 c') | % 30
  \voiceOne \slashedGrace { g'8\accent_3( } f'4.\trill ees'16 d') \slashedGrace { g'8\accent( } f'4.\trill ees'16 d') | % 31
  \slashedGrace { f'8\accent_4( } ees'4.\trill d'16 c') \slashedGrace { f'8\accent( } ees'4.\trill d'16 c') | % 32
  \slashedGrace { c''8\accent( } bes'4.\trill aes'16\> g') \slashedGrace { c''8\accent( } bes'4.\trill aes'16 g'\!) \oneVoice | % 33
  \tuplet 3/2 4 { aes'8\mf\staccato c''\staccato aes'\staccato f'( c') aes\staccato } \slashedGrace { aes8( } \afterGrace g2\trill { f16 aes g) } | % 34
  \tuplet 3/2 4 { f8\staccato aes'\staccato f'\staccato c'( aes) f\staccato } \slashedGrace { f8_3( } \afterGrace ees2\trill { d16 f ees) } | % 35
  \tuplet 3/2 4 { d8 bes f d'^4 bes f' d'^0 bes' f' d'' bes' f''^3 } | % 36
  \tuplet 3/2 4 { \hold "1" d''8\startTextSpan aes''^4 f'' d''\stopTextSpan bes'\> aes' f' d'^0( f''^3 d'' bes' f'\!) } | % 37
  g'16( aes' bes' c'' bes' c'' d'' ees'' f'' g'' aes'' bes'' aes''^3 g'' f'' ees'') | % 38
  d''16( f'' aes' bes' ces'' aes' f'^2 ees' d'^0 aes' f' d' bes c'! aes bes) | % 39
  g16( bes ees' g' bes' c'' d''^1 ees'' f''^1 g'' aes'' bes'' aes'' g'' f''^3 ees'') | % 40
  d''16( f'' aes' bes' ces'' aes' f'^2 ees' d'^0 aes' f' d' bes c'! aes bes) | % 41
  g16( bes c' d' ees' f' g' aes' bes' d''^1 ees'' g'' f'' ees'' d''^3 c'') | % 42
  b'!16( d'' f'\< g' aes' f' d' c' b d'_4 aes d' g d' f d'\!) | % 43
  ees16(\mf g b c' \slashedGrace { d'8\accent } \afterGrace c'4\trill { b16 c') } ees16( g b c' \slashedGrace { d'8\accent } \afterGrace c'4\trill { b16 c') } | % 44
  e!16( g bes_1 des' \slashedGrace { ees'8\accent } \afterGrace des'4^\trillFlat { c'16 des') } e!16( g bes des' \slashedGrace { ees'!8\accent } \afterGrace des'4^\trillFlat { c'16 des') } | % 45
  f16( aes b! c' \slashedGrace { des'8\accent } \afterGrace c'4^\trillFlat { b16 c') } f16( aes b c' \slashedGrace { des'!8\accent } \afterGrace c'4^\trillFlat { b16 c') } | % 46
  fis16(^3\< a! c' ees' fis'^3 a'^0 c'' d''\!) ees''(\> c'' a'^0 fis' ees' c' a fis^4\!) | % 47
  g16(\p^0 b d' g' \slashedGrace { a'8\accent } \afterGrace g'4\trill { fis'16 g') } g16( b d' g' \slashedGrace { a'8\accent } \afterGrace g'4\trill { fis'16 g') } | % 48
  aes16( c' ees' g' \slashedGrace { aes'8\accent } \afterGrace g'4\trill { fis'16 g') } aes16( c' ees' f'! \slashedGrace { aes'8\accent } \afterGrace f'4\trill { ees'16 f') } | % 49
  g16( b^3 d' f' \slashedGrace { g'8\accent } \afterGrace f'4\trill { e'16 f') } g16( b d' ees' \slashedGrace { f'8\accent } \afterGrace ees'4\trill { d'16 ees') } | % 50
  fis16(_4 a c' ees' \slashedGrace { f'!8\accent } \afterGrace ees'4\trill { d'16 ees') } f!16(_3 aes b! d'_2 \slashedGrace { ees'!8\accent } \afterGrace d'4\trill { c'16 d') } | % 51
  \spanBelow "cresc." ees16(^2\startTextSpan g b! c' \slashedGrace { d'8\accent } \afterGrace c'4\trill { b16 c') } f16( aes b! c' \slashedGrace { d'8\accent } \afterGrace c'4\trill { b16 c') } | % 52
  g16( c' ees' g' \slashedGrace { aes'8\accent } \afterGrace g'4\trill { fis'16 g') } g16( b d' g' \slashedGrace { aes'8\accent } \afterGrace g'4\trill\stopTextSpan { fis'16 g') } | % 53
  \tuplet 3/2 4 { c8\f g_4 e! c' g e' c' g' e' c'' g' e'' } | % 54
  \slashedGrace { d''8( } c''8. b'16 \slashedGrace { b'8_3 } a'8. g'16) \slashedGrace { g'8_3( } f'8. e'16 \slashedGrace { e'8_3 } d'8. c'16) | % 55
  \tuplet 3/2 4 { d8 b f d'^4 b f'^1 d'^0 b' f' d'' \hold "1" b'\startTextSpan f''^4\stopTextSpan } | % 56
  \slashedGrace { e''8_4( } d''8. c''16 \slashedGrace { c''8_4 } b'8. a'16) \slashedGrace { a'8_4( } g'8. f'16 \slashedGrace { f'8_4 } e'8. d'16) | % 57
  \tuplet 3/2 4 { e8^2 c' g e' c' g' e' c'' g' e'' c'' g''^4 } | % 58
  \slashedGrace { f''8( } e''8. d''16 \slashedGrace { d''8_3 } c''8. b'16) \slashedGrace { b'8_3( } a'8. g'16 \slashedGrace { g'8_3 } f'8. e'16) | % 59
  \tuplet 3/2 4 { f8 c' a f' c' a'^4 f' c'' a'^0 f''^2 c'' a'' } | % 60
  b'16(\mf d'' fis'' g'' \slashedGrace { a''8 } \afterGrace g''4\accent\trill { fis''16 g'') } a'16( c'' e'' f''! \slashedGrace { g''8 } \afterGrace f''4\accent\trill { e''16 f'') } | % 61
  g'16(^1 b' d'' e'' \slashedGrace { f''8 } \afterGrace e''4\accent\trill { d''16 e'') } f'16( a' cis'' d'' \slashedGrace { e''8 } \afterGrace d''4\accent\trill { cis''16 d'') } | % 62
  e'16( g' b' c''! \slashedGrace { d''8 } \afterGrace c''4\accent\trill { b'16 c'') } f'16( a'^0 b' c'' \slashedGrace { d''8 } \afterGrace c''4\accent\trill { b'16 c'') } | % 63
  g16( c' e' g' \slashedGrace { a'8 } \afterGrace g'4\accent\trill { f'16 g') } g16( b\> d' g' \slashedGrace { a'8 } \afterGrace g'4\accent\trill\! { f'16 g') } | % 64
  c16(\p e g_0 b c' e' f' g' aes' f' d'^0 f''^4 d''^3 b' g' f') | % 65
  e'16( fis' a' g' f'! e' d'^0 c' b d'_4 aes d' g d' f d') | % 66
  e16( g_0 a b c' e' f' g' aes' f' d' f''^4 d''^3 b' g' f') | % 67
  e'16( fis' a' g' f'! e' d' c' b^0 d' aes d' g d' f d') | % 68
  e16( g c' bes a f e cis' d') fis( a c'! b! g_0 fis_2 dis' | % 69
  e'16) gis(_1 b_2 d'_4 c' a g! e' f') a( c' e' d' b a fis' | % 70
  g'16) b( d' f'! e' g' b^1 d' c') e'^4( gis^1 b a c' e g!_4) | % 71
  \slashedGrace { g8( } f4.\trill e16 d) g4( \slashedGrace { c'8 } \afterGrace b4\trill { a16 b) } | % 72
  c'8 c''16 g' e' c' g e c2 \bar "|." % 73
}

"viola-19-lower" = \absolute {
  \key c \major \numericTimeSignature \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s1 | % 11
  g2\sf g\sf | % 12
  s1 | % 13
  g2\sf g\sf | % 14
  s1 | % 15
  s1 | % 16
  s1 | % 17
  s1 | % 18
  s1\> | % 19
  s2 s2\! | % 20
  s1 | % 21
  s1 | % 22
  s1 | % 23
  s1 | % 24
  s1 | % 25
  s1 | % 26
  s1 | % 27
  s1 | % 28
  s1 | % 29
  s1 | % 30
  g2\sf g\sf | % 31
  c2\sf c\sf | % 32
  c'2\sf c'\sf | % 33
  s1 | % 34
  s1 | % 35
  s1 | % 36
  s1 | % 37
  s1 | % 38
  s1 | % 39
  s1 | % 40
  s1 | % 41
  s1 | % 42
  s1 | % 43
  s1 | % 44
  s1 | % 45
  s1 | % 46
  s1 | % 47
  s1 | % 48
  s1 | % 49
  s1 | % 50
  s1 | % 51
  s1 | % 52
  s1 | % 53
  s1 | % 54
  s1 | % 55
  s1 | % 56
  s1 | % 57
  s1 | % 58
  s1 | % 59
  s1 | % 60
  s1 | % 61
  s1 | % 62
  s1 | % 63
  s1 | % 64
  s1 | % 65
  s1 | % 66
  s1 | % 67
  s1 | % 68
  s1 | % 69
  s1 | % 70
  s1 | % 71
  s1 | % 72
  s1 \bar "|." % 73
}
