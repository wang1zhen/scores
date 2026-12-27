\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 23–25 页。

"viola-14-bowings" = \absolute {
  \clef alto \key d \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." <d a>2 <a fis'> | <d b>2 <b g'> \bar "||"
  \mark \markup \small \bold "2." a4( d') <d' e'>2 \bar "||" a4( cis') <cis' a'>2 \bar "||"
  \mark \markup \small \bold "3." <d a>8\tenuto( <a fis'>\tenuto) <a fis'>\tenuto( <d a>\tenuto) <d a>8\tenuto( <a fis'>\tenuto) <a fis'>\tenuto( <d a>\tenuto) \bar "||"
  \mark \markup \small \bold "4." \tuplet 3/2 4 { d8( a fis') fis'( a d) d( b g') g'( b d) } \bar "||"
}

"viola-14" = \absolute {
  \clef alto \key d \major \numericTimeSignature \time 4/4
  \tempo "Moderato"
  \voiceOne
  \oneVoice d16( a) \holdAbove "2" fis'\startTextSpan a fis' a fis'( a) d( a) fis' a fis' a fis'( a)\stopTextSpan | % 1
  \holdAbove "1" d16(\startTextSpan b) g' b g' b g'( b) d( b) g' b g' b g'( b)\stopTextSpan | % 2
  d16( cis')^4 g' cis' g' cis' g'( cis') d( cis') g' cis' g' cis' g'( cis') | % 3
  d16( d')^4 fis' d' fis' d' fis'( d') fis( d') fis' d' fis' d' fis'( d') | % 4
  a16( d')^4 e' d' e' d' e'( d') a( cis') a' cis' a' cis' a'( cis') | % 5
  e16(^1 e') g' e' g' e' g'( e') g(^3 e') g' e' g' e' g'( e') | % 6
  b16( e') fis' e' fis' e' fis'( e') b( dis') b' dis' b' dis' b'( dis') | % 7
  \hold "1" b16(\startTextSpan^1 e')^3 c''^4 e' c'' e' c''( e') b(^1 dis')^3 b'^4 dis' b' dis' b'( dis') | % 8
  b16(^1 cis'!) ais' cis' ais' cis' ais'( cis') b( dis') b' dis' b' dis' b'( dis')\stopTextSpan | % 9
  c'16(^1 e') g' e' g' e' g'( e') c'( e') a' e' a' e' a'( e') | % 10
  b16(^1 dis') b' dis' b' dis' b'( dis') b'4 r | % 11
  g16(^0 d')^0 b'^1 d' b' d' b'( d') g( d') b' d' b' d' b'( d') | % 12
  g16( e') c'' e' c'' e' c''( e') g( e') c'' e' c'' e' c''( e') | % 13
  g16( fis')^3 c''^2 fis' c'' fis' c''( fis') g( fis') c'' fis' c'' fis' c''( fis') | % 14
  g16( g')^3 b'^1 g' b' g' b'( g') b( g') b' g' b' g' b'( g') | % 15
  d'16(^4 g') a'^0 g' a' g' a'( g') d'(^4 fis') d'' fis' d'' fis' d''( fis') | % 16
  a16( a')^4 c'' a' c'' a' c''( a') c'(^3 a') c'' a' c'' a' c''( a') | % 17
  e'16( a')^4 b'^1 a' b' a' b'( a') e'( gis') e'' gis' e'' gis' e''( gis') | % 18
  \hold "1" e'16(\startTextSpan^1 a')^3 f''^4 a' f'' a' f''( a') e'(^1 gis')^3 e''^4 gis' e'' gis' e''( gis') | % 19
  e'16( fis'!) dis'' fis' dis'' fis' dis''( fis') e'( gis') e'' gis' e'' gis' e''( gis')\stopTextSpan | % 20
  f'16(^1 a') c'' a' c'' a' c''( a') f'( a') d'' a' d'' a' d''( a') | % 21
  e'16(^1 gis') e'' gis' e'' gis' e''( gis') e''4 r | % 22
  c16( g!) e' g e' g e'( g) c( g) e' g e' g e'( g) | % 23
  c16( a) f' a f' a f'( a) c( a) f' a f' a f'( a) | % 24
  c16( b)_3 f'_2 b f' b f'( b) c( b) f' b f' b f'( b) | % 25
  c16( c')_3 e'_1 c' e' c' e'( c') e( c') e' c' e' c' e'( c') | % 26
  g16(_4 c')_3 d'_0 c' d' c' d'( c') g( b) g' b g' b g'( b) | % 27
  d16( d') f' d' f' d' f'( d') f( d') f' d' f' d' f'( d') | % 28
  a16(^1 d')^4 e'^1 d' e' d' e'( d') a( cis'!) a' cis' a' cis' a'( cis') | % 29
  \hold "1" a16(\startTextSpan^1 d')^3 bes'^4 d' bes' d' bes'( d') a(^1 cis')^3 a'^4 cis' a' cis' a'( cis') | % 30
  a16( b!) gis' b gis' b gis'( b) a( cis') a' cis' a' cis' a'( cis')\stopTextSpan | % 31
  bes16(^1 d') f' d' f' d' f'( d') bes( d') g'! d' g' d' g'( d') | % 32
  a16(^1 cis') a' cis' a' cis' a'( cis') a'4 r | % 33
  f16(^1 c') a' c' a' c' a'( c') f( c') a' c' a' c' a'( c') | % 34
  f16( d') bes' d' bes' d' bes'( d') f( d') bes' d' bes' d' bes'( d') | % 35
  f16(^1 e')^4 bes'^3 e' bes' e' bes'( e') f( e') bes' e' bes' e' bes'( e') | % 36
  f16( f') a' f' a' f' a'( f') a( f') a' f' a' f' a'( f') | % 37
  c'16( f') g' f' g' f' g'( f') c'( e') c'' e' c'' e' c''( e') | % 38
  c16(_0 c')_3 ees' c' ees' c' ees'( c') ees( c') ees' c' ees' c' ees'( c') | % 39
  \hold "4" g16(\startTextSpan c') d'^0 c' d' c' d'( c') g(^4 b)^2 g' b g' b g'( b)\stopTextSpan | % 40
  g16(^0 g') bes' g' bes' g' bes'( g') bes( g') bes' g' bes' g' bes'( g') | % 41
  \hold "4" d'16(\startTextSpan g') a'^0 g' a' g' a'( g') d'( fis') d'' fis' d'' fis' d''( fis')\stopTextSpan | % 42
  d16( d') f' d' f' d' f'( d') f( d') f' d' f' d' f'( d') | % 43
  a16( d') e' d' e' d' e'( d') a( cis') a' cis' a' cis' a'( cis') | % 44
  a16(^1 d')^3 bes'^4 d' bes' d' bes'( d') a(^1 e')^3 g' e' g' e' g'( e') | % 45
  a16( cis') a' cis' a' cis' a'( cis') a( d')^4 f' d' f' d' f'( d') | % 46
  a16( b!) gis' b gis' b gis'( b) a( cis') e' cis' e' cis' e'( cis') | % 47
  d16( a) f' a f' a f'( a) d( a) f' a f' a f'( a) | % 48
  e16(^1 cis'!)^3 g'^2 cis'^3 g' cis' g'( cis') e( cis') g' cis' g' cis' g'( cis') | % 49
  f16(^1 d') a' d' a' d' a'( d') f( d') a' d' a' d' a'( d') | % 50
  g16^0 d'^0 bes' d' bes' d' bes' d' g d' bes' d' bes' d' bes' d' | % 51
  g16( e') cis''! e' cis'' e' cis''( e') g( e') cis'' e' cis'' e' cis''( e') | % 52
  gis16( f') d'' f' d'' f' d''( f') gis( f') d'' f' d'' f' d''( f') | % 53
  a16( f') d'' f' d'' f' d''( f') a( f') d'' f' d'' f' d''( f') | % 54
  a16( e') cis'' e' cis'' e' cis''( e') a( e') cis'' e' cis'' e' cis''( e') | % 55
  d16( a) fis'! a fis' a fis'( a) d( a) fis' a fis' a fis'( a) | % 56
  d16( b) g' b g' b g'( b) d( b) g' b g' b g'( b) | % 57
  d16( cis')^4 g'^3 cis' g' cis' g'( cis') d( cis')^4 g'^3 cis' g' cis' g'( cis') | % 58
  d16( d')^4 fis' d' fis' d' fis'( d') d( d')^4 fis' d' fis' d' fis'( d') | % 59
  fis16(^1 d') a' d' a' d' a'( d') fis( d') c'' d' c'' d' c''( d') | % 60
  g16(^0 d') c'' d' c'' d' c''( d') g( d') b' d' b' d' b'( d') | % 61
  ais16(^1 fis') cis'' fis' cis'' fis' cis''( fis') ais( fis') e'' fis' e'' fis' e''( fis') | % 62
  b16( fis') e'' fis' e'' fis' e''( fis') b( fis') d'' fis' b fis' d''( fis') | % 63
  cis'16(^1 a') e'' a' e'' a' e''( a') cis'( a') g'' a' g'' a' g''( a') | % 64
  d'16( a') fis'' a' fis'' a' fis''( a') g(^0 b')^3 e'' b' e'' b' e''( b') | % 65
  a16(^1 fis') d'' fis' d'' fis' d''( fis') a( e') cis'' e' cis'' e' cis''( e') | % 66
  \hold "4" d'16(^4\startTextSpan fis') a'^0 fis' b' fis' a'( fis') d'(^4 fis') a' fis' b' fis' a'( fis')\stopTextSpan | % 67
  \hold "4" cis'16(^4\startTextSpan g')^3 a'^0 g' bes' g' a'( g') cis'( g') a' g' bes' g' a'( g')\stopTextSpan | % 68
  d'16(^4 fis') a'^0 fis' b'! fis' a'( fis') d'(^4 fis') a'^0 fis' b' fis' a'( fis') | % 69
  cis'16(^4 g')^3 a'^0 g' bes' g' a'( g') cis'(^4 g')^3 a'^0 g' bes' g' a'( g') | % 70
  d'16(^4 fis')^2 a'^0 fis' b'! fis' a'( fis') a( e') cis'' e' d'' e' cis''( e') | % 71
  b16(^1 d') fis' d' g' d' fis'( d') fis( cis') a' cis' b' cis' a'( cis') | % 72
  g16(_4 b) d' b e' b d'( b) d( a) fis' a g' a fis'( a) | % 73
  g16(_4 b) e' b e' b e'( b) a( cis') a' cis' a' cis' a'( cis') | % 74
  d'16( fis') a' fis' b' fis' a'( fis') d'( fis') a' fis' b' fis' a'( fis') | % 75
  cis'16( g') a' g' bes' g' a'( g') cis'( g') a' g' bes' g' a'( g') | % 76
  d'16( fis') a' fis' b'! fis' a'( fis') d'( fis') a' fis' b' fis' a'( fis') | % 77
  cis'16( g') a' g' bes' g' a'( g') cis'( g') a' g' bes' g' a'( g') | % 78
  d'16(^4 fis')^2 a'^0 fis' b'! fis' a'( fis') a( e') cis'' e' d'' e' cis''( e') | % 79
  b16(^1 d') fis' d' g' d' fis'( d') fis( cis') a' cis' b' cis' a'( cis') | % 80
  g16(^4 b) d' b e' b d'( b) d( a) fis' a g' a fis'( a) | % 81
  g16(^4 b) e' b e' b e'( b) a( cis') a' cis' a' cis' a'( cis') | % 82
  d16( d') fis' d' fis' d' fis'( d') fis( d') fis' d' fis' d' fis'( d') | % 83
  d16( d') fis' d' fis' d' fis'( d') fis( d') fis' d' fis' d' fis'( d') | % 84
  d16( d') fis' d' fis' d' fis'( d') d( d') fis' d' fis' d' fis'( d') | % 85
  d8[(^\trill_2 \grace { cis16_1 d_2 } e16)_3 fis]_4 g[_0 a b cis'] d'[^0 e' fis' g'] a'[^0 b' cis'' d''] | % 86
  d4 r r2 \bar "|." % 87
}

"viola-14-lower" = \absolute {
  \key d \major \numericTimeSignature \time 4/4
  \voiceTwo
  \hold "1" s2.\startTextSpan s8. s16\stopTextSpan | % 1
  s8 \hold "3" s2.\startTextSpan s16 s16\stopTextSpan | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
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
  s1 | % 31
  s1 | % 32
  s1 | % 33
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
  s16 \hold "2" s2.\startTextSpan s8 s16\stopTextSpan | % 67
  s16 \hold "3" s2.\startTextSpan s8 s16\stopTextSpan | % 68
  s1 | % 69
  s1 | % 70
  s1 | % 71
  s1 | % 72
  s1 | % 73
  s1 | % 74
  s1 | % 75
  s1 | % 76
  s1 | % 77
  s1 | % 78
  s1 | % 79
  s1 | % 80
  s1 | % 81
  s1 | % 82
  s1 | % 83
  s1 | % 84
  s1 | % 85
  s1 | % 86
  s1 \bar "|." % 87
}

"viola-14-middle" = \absolute {
  \key d \major \numericTimeSignature \time 4/4
  \voiceThree
  s1 | % 1
  s16 \holdAbove "2" s2.\startTextSpan s8 s16\stopTextSpan | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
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
  s1 | % 31
  s1 | % 32
  s1 | % 33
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
  s1 | % 73
  s1 | % 74
  s1 | % 75
  s1 | % 76
  s1 | % 77
  s1 | % 78
  s1 | % 79
  s1 | % 80
  s1 | % 81
  s1 | % 82
  s1 | % 83
  s1 | % 84
  s1 | % 85
  s1 | % 86
  s1 \bar "|." % 87
}
