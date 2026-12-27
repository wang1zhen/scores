\version "2.24.4"

% 小提琴版 王振山编订，人民音乐出版社。PDF 第 39–40 页。

"violin-18" = \absolute {
  \clef treble \key g \major \time 4/4
  \tempo "Moderato"
  \voiceOne
  \oneVoice \tuplet 3/2 4 { g8\f\staccato d'_4\staccato b\staccato g'\staccato d'_0\staccato b'\staccato g'\staccato d''\staccato b'\staccato g''\staccato d''\staccato b''\staccato } | % 1
  \plainTriplets \slashedGrace { a''8( } g''8.)(\trill fis''16 \slashedGrace { fis''8^3\=1( } e''8.\=1)\trill d''16) \slashedGrace { d''8^3( } c''8.)(\trill b'16 \slashedGrace { b'8^3\=1( } a'8.\=1)\trill g'16) | % 2
  \tuplet 3/2 4 { d'8 a'_4^\markup \italic "simile" fis' d'' a'^0 fis''^3 d'' a''^4 fis''^3 d'' a'^0 b' } | % 3
  \slashedGrace { d''8( } c''8.)(\trill b'16 \slashedGrace { b'8^3 } a'8.\trill g'16) \slashedGrace { g'8^3( } fis'8.)(\trill e'16 \slashedGrace { e'8^3 } d'8.\trill c'16) | % 4
  \slashedGrace { c'8_3( } b4.)(\trill\fz a16 g) \slashedGrace { d'8( } c'4.)(\trill\fz b16 a) | % 5
  \slashedGrace { c'8( } b4.)(\trill\fz a16 g) \slashedGrace { g'8^4( } f'4.)(\trill\fz_"IV" e'16 d') | % 6
  \slashedGrace { f'!8^4( } e'4.)(\trill\fz_"III" d'16 c') \slashedGrace { g'8^4( } f'!4.)(\trill\fz e'16 d') | % 7
  \slashedGrace { f'!8^4( } e'4.)(\trill\fz d'16 c') \slashedGrace { a'8^4( } g'4.)(\trill\fz_"I" fis'!16 e') | % 8
  \slashedGrace { g'8( } fis'4.)(\trill\fz e'16 d') \slashedGrace { a'8( } g'4.)(\trill\fz fis'16 e') | % 9
  \slashedGrace { g'8( } fis'4.)(\trill\fz e'16 d') \slashedGrace { d''8( } c''4.)(\trill\fz b'16 a') | % 10
  \numberedTriplets \tuplet 3/2 4 { b'8 d'''^4 b'' g'' d'' b'' g'' g' a'^0 b'^1 c'' d'' } \plainTriplets | % 11
  \voiceOne \slashedGrace { d''8( } c''4.)(\trill b'16 a') \slashedGrace { d''8( } c''4.)(\trill b'16 a') \oneVoice | % 12
  \tuplet 3/2 4 { b'8 d'''^4 b'' g'' d'' b'' g'' g' a'^0 b' c'' d'' } | % 13
  \voiceOne \slashedGrace { d''8( } c''4.)(\trill b'16 a') \slashedGrace { d''8( } c''4.)(\trill b'16 a') \oneVoice | % 14
  \tuplet 3/2 4 { b'8 g b d'( g') b' } \slashedGrace { d''8( } \afterGrace c''2)(\trill\fz { b'16 c'') } | % 15
  \tuplet 3/2 4 { d''8 b d'^0 g'^1( b') d'' } \slashedGrace { fis''8( } \afterGrace e''2)(\trill\fz { d''16 e'') } | % 16
  \tuplet 3/2 4 { fis''8 d'_0 fis'_2 a'( d'') fis'' } \slashedGrace { a''8( } \afterGrace g''2)(\trill\fz { fis''16 g'') } | % 17
  \tuplet 3/2 4 { a''8 fis' a' d''^1( fis'') a'' } \slashedGrace { c'''8( } \afterGrace b''2)(\trill\fz { a''16 b'') } | % 18
  \slashedGrace { d'''8( } c'''4..)(\trill\fz b''16 \slashedGrace { b''8_4 } a''4.._3\trill\fz g''16) | % 19
  \slashedGrace { g''8^4( } fis''4..)(_3\trill\fz e''16 \slashedGrace { e''8^4 } d''4.._3\trill\fz c''16) | % 20
  b'16(_\markup \italic "dolce" c'' d'' e''^4 d'' e''^0 fis'' g'' a''^1 b'' c''' d''' c''' b'' a'' g'') | % 21
  fis''16(^3 a''^4 c''^1 d'' ees'' c'' a'^0 g'^3 fis' a'_4 ees' a' d' a' c' a') | % 22
  b16( d'_0 g'_1 b' d'' e''! fis'' g'' a'' b'' c''' d''' c''' b'' a'' g'') | % 23
  fis''16(^3 a''^4 c''^1 d'' ees'' c'' a'^0 g'^3 fis' a' ees' a' d' a' c' a') | % 24
  \slashedGrace { c'8( } b4.)(\trill\fz a16 g) \slashedGrace { d'8( } c'4.)(\trill\fz b16 a) | % 25
  \slashedGrace { c'8( } b4.)(\trill\fz a16 g) \slashedGrace { d'8( } c'4.)(\trill\fz b16 a) | % 26
  \slashedGrace { c'8( } bes4.)(\trill\fz a16 g) \slashedGrace { d'8( } c'4.)(\trill\fz bes16 a) | % 27
  \slashedGrace { ees'8^4( } d'4.)(^\trillFlat\fz c'16_\markup \italic "cresc." bes) \slashedGrace { f'!8^4( } ees'!4.)(^\trillNatural\fz d'16 c') | % 28
  \slashedGrace { g'8^3( } fis'!4.)(\trill\fz e'!16 d') \slashedGrace { a'8( } g'4.)(\trill\fz fis'16 e') | % 29
  \slashedGrace { bes'8^4( } a'4.)(^\trillFlat\fz g'16 fis'!) \slashedGrace { c''8^4( } bes'!4.)(\trill\fz a'16 g') | % 30
  \voiceOne \slashedGrace { d''8(\f } c''4.)(\trill bes'16 a') \slashedGrace { d''8( } c''4.)(\trill bes'16 a') | % 31
  \slashedGrace { c''8^4( } bes'4.)(\trill a'16 g') \slashedGrace { c''8( } bes'4.)(\trill a'16 g') | % 32
  \slashedGrace { g''8( } f''4.)(\trill ees''16 d'') \slashedGrace { g''8( } f''4.)(\trill ees''16 d'') \oneVoice | % 33
  \numberedTriplets \tuplet 3/2 4 { ees''8 g'' ees'' c''^4( g') ees' } \plainTriplets \slashedGrace { ees'8( } \afterGrace d'2)(\trill\fz { c'16 ees' d') } | % 34
  \tuplet 3/2 4 { c'8 ees'' c'' g'( ees') c' } \slashedGrace { c'8^3( } \afterGrace bes2)(\trill\fz { a16 c' bes) } | % 35
  \tuplet 3/2 4 { a8 f' c' a'_4 f' c'' a'^0 f'' c'' a'' f'' c'''_3 } | % 36
  \tuplet 3/2 4 { a''8 ees''' c''' a'' f'' ees'' c''^1 a'^0(_\markup \italic "dim." c'''^3 a'' f'' ees'') } | % 37
  d''16(_\markup \italic "dolce" ees'' f'' g'' f'' g'' a'' bes'' c'''^1 d''' ees''' f''' ees''' d'''_3 c''' bes'') | % 38
  a''16(^1 c''' ees'' f'' ges'' ees'' c'' bes' a'^0_1 ees''^4 c'' a' f' g'! ees' f') | % 39
  d'16( f' bes' d''_1 f'' g'' a'' bes'' c'''^1 d''' ees''' f''' ees''' d'''^3 c''' bes'') | % 40
  a''16(^1 c''' ees'' f'' ges'' ees'' c'' bes' a'^0_"I" ees''^4 c'' a' f' g'! ees' f') | % 41
  d'16(_0 f' g' a' bes' c'' d''^1 ees''^2 f'' a'' bes'' d''' c''' bes'' a'' g'') | % 42
  fis''!16(^3 a''^4 c''^1 d'' ees'' c'' a'^0 g'^3 fis' a'_4 ees' a' d' a' c' a') | % 43
  bes16( d' fis'! g' \slashedGrace { a'8 } \afterGrace g'4\accent\trill { fis'16 g') } bes16( d' fis' g' \slashedGrace { a'8 } \afterGrace g'4\accent\trill { fis'16 g') } | % 44
  b!16(^1 d' f' aes' \slashedGrace { bes'8 } \afterGrace aes'4\accent^\trillFlat { g'16 aes') } b!16( d' f' aes' \slashedGrace { bes'!8 } \afterGrace aes'4\accent\trill { g'16 aes') } | % 45
  c'16(^2 ees' fis'! g' \slashedGrace { aes'8 } \afterGrace g'4\accent^\trillFlat { fis'16 <c'\harmonic g'>) } c'!16(^2 ees' fis' g' \slashedGrace { aes'8 } \afterGrace g'4\accent\trill { fis'16 g') } | % 46
  cis'16(^3\< e'! g' bes' cis''^3 e''^0 g'' a''\!) bes''(\> g'' e''^0 cis''^3 bes' g' e' cis'_4\!) | % 47
  d'16(\p fis' a' d'' \slashedGrace { e''8 } \afterGrace d''4\accent\trill { cis''16 d'') } d'16( fis' a' d'' \slashedGrace { e''8 } \afterGrace d''4\accent\trill { cis''!16 d'') } | % 48
  ees'16( g' bes' d'' \slashedGrace { ees''8 } \afterGrace d''4\accent^\trillFlat { cis''16 d'') } ees'16( g' b'! c''! \slashedGrace { d''8 } \afterGrace c''4\accent\trill { b'!16 c'') } | % 49
  d'16(^0 fis'^3 a'^0 c''^2 \slashedGrace { d''8 } \afterGrace c''4\accent\trill { b'16 c'') } d'16(^0 fis'^2 g' bes' \slashedGrace { c''8 } \afterGrace bes'4\accent\trill { a'16 bes') } | % 50
  cis'16(^4 e'! g' bes' \slashedGrace { c''!8 } \afterGrace bes'4\accent\trill { a'16 bes') } c'!16(_2 ees' fis'! a' \slashedGrace { bes'!8 } \afterGrace a'4\accent^\trillFlat { g'16 a') } | % 51
  bes16(_\markup \italic "cresc." d'^0 fis'!^2 g' \slashedGrace { a'8 } \afterGrace g'4\accent\trill { fis'16 g') } c'16( ees' fis' g' \slashedGrace { a'8 } \afterGrace g'4\accent\trill { fis'16 g') } | % 52
  d'16( g' bes' d'' \slashedGrace { ees''8 } \afterGrace d''4\accent^\trillFlat { cis''16 d'') } d'16( fis' a' d'' \slashedGrace { ees''8 } \afterGrace d''4\accent^\trillFlat { cis''16 d'') } | % 53
  \numberedTriplets \tuplet 3/2 4 { g8\f d'_4 b! g' d'_0 b' } \plainTriplets \tuplet 3/2 4 { g' d'' b' g'' d'' b'' } | % 54
  \slashedGrace { a''8^3( } g''8.)(\trill fis''16 \slashedGrace { fis''8^3 } e''8.\trill d''16) \slashedGrace { d''8^3( } c''8.)(\trill b'16 \slashedGrace { b'8^3 } a'8.\trill g'16) | % 55
  \tuplet 3/2 4 { a8 fis' c' a'_4 fis' c''^1 a'^0 fis''^1 c'' a'' fis'' c'''^4_"II" } | % 56
  \slashedGrace { b''8^3( } a''8.)(\trill g''16 \slashedGrace { g''8^4 } fis''8.\trill e''16) \slashedGrace { e''8^4( } d''8.)(\trill c''16 \slashedGrace { c''8^4 } b'8.\trill a'16) | % 57
  \tuplet 3/2 4 { b8_1 g' d'_0 b'^1 g' d'' b' g'' d'' b'' g'' d'''^4 } | % 58
  \slashedGrace { c'''8^3( } b''8.)(\trill a''16 \slashedGrace { a''8^3 } g''8.\trill fis''16) \slashedGrace { fis''8^3( } e''8.)(\trill d''16 \slashedGrace { d''8^3 } c''8.\trill b'16) | % 59
  \tuplet 3/2 4 { c'8 g' e' c'' g' e''^4 c'' \spanBelow "IV" g''^3\startTextSpan e'' c''' g'' e''' } | % 60
  fis''16(_2 a'' cis''' d''' \slashedGrace { e'''8 } \afterGrace d'''4\accent\trill { cis'''16 d''') } e''16(^1 g'' b'' c'''! \slashedGrace { d'''8 } \afterGrace c'''4\accent\trill\stopTextSpan { b''16 c''') } | % 61
  d''16(^1 fis'' a'' b'' \slashedGrace { c'''8 } \afterGrace b''4\accent\trill { a''16 b'') } c''16(^1 e'' gis'' a'' \slashedGrace { b''8 } \afterGrace a''4\accent\trill { gis''16 a'') } | % 62
  b'16(^1 d'' fis''_\markup \italic "dim." g''! \slashedGrace { a''8 } \afterGrace g''4\accent\trill { fis''16 <c''\harmonic g''>) } c''16( e'' fis'' g'' \slashedGrace { a''8 } \afterGrace g''4\accent\trill { fis''16 g'') } | % 63
  d'16( g' b' d'' \slashedGrace { e''8 } \afterGrace d''4\accent\trill { cis''16 d'') } d'16( fis' a' d'' \slashedGrace { e''8 } \afterGrace d''4\accent\trill { cis''16 d'') } | % 64
  g16(_\markup \italic "dolce" b d'_0 fis' g' b' c''!^2 d'' ees'' c'' a'^0 c'''^4 a''^3 fis''^1 d'' c'') | % 65
  b'16(^1 cis'' e''!^4 d'' c''! b' a'^0 g' fis' a'_4 ees' a' d' a' c' a') | % 66
  b16( d'_0 e' fis' g' b' c'' d'' ees'' c'' a'^0 c'''^4 a''^3 fis'' d'' c'') | % 67
  b'16( cis'' e''! d'' c''! b' a' g' fis' a'_4 ees' a' d' a' c' a') | % 68
  b16( d' g' f' e'! c' b gis' a') cis'( e' g'! f' d'^0 cis'^2 ais'^3 | % 69
  b'16^4) dis'(^1_"I" fis' a'! g' e' d'! b' c'') e'( g' b' a' fis' e' cis'' | % 70
  d''16_\markup \italic "cresc.") fis'( a' c''! b' d'' fis'_1 a') g'( b' dis'_1 fis'_2 e' g' b_4 d'!) | % 71
  c'4.(\f\trill b16_2 a) d'4^0( \afterGrace fis'4\trill { e'16 fis') } | % 72
  g'8 g''16 d'' b' g' d' b g2 \bar "|." % 73
}

"violin-18-lower" = \absolute {
  \key g \major \time 4/4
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
  d'2\fz d'\fz | % 12
  s1 | % 13
  d'2\fz d'\fz | % 14
  s1 | % 15
  s1 | % 16
  s1 | % 17
  s1 | % 18
  s1 | % 19
  s1 | % 20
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
  d'2_0\fz d'\fz | % 31
  g2\fz g\fz | % 32
  g'2\fz g'\fz | % 33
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
