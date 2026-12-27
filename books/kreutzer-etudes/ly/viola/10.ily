\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 17–18 页。

"viola-10" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 4/4
  \tempo "Allegro"
  \voiceOne
  \oneVoice c8\f c''16 g' e' c' g e c8 e''16 c'' g' e' c' g | % 1
  e8 g''16^4 e'' c''^4 g' e' c' g8^0 c''16^2 g' e' g' e' c' | % 2
  b8^2 d''16 b' g' d'^0 b g d8 g''16^4 d'' b' g' d'^0 b^2 | % 3
  g8 \clef treble b''16^4 g'' d'' b' g' d'_0 \clef alto b8^2 d''16 b' g' d' g' f' | % 4
  e'8 c16 e g^0 c' e' g' a'8_4 c16 e a c' e' a' | % 5
  f'8 d16 f a d' f' a'^0 b'8 d16 f b d'^0 f' b' | % 6
  g'8 e16 g b e' g' b' c''8 e16 g c' e' g' c'' | % 7
  a'8_0 f16 a c' f' a'^0 c'' d''8 f16 a d'^0 f' a'^0 d'' | % 8
  b'8 g16 b d' g' b' d'' ees''8 fis16 a c' fis' a'^0 c'' | % 9
  b'8 g16 b d' g' b' d'' ees''8 fis16 a c' fis' a' c'' | % 10
  b'8 g''16^4 d'' b' g' d'^0_\fing "(2" b^2_4 g2^0_\fing "2)" | % 11
  c8 c''16 g' ees' c' g ees c8 ees''16 c'' g' ees' c' g | % 12
  ees8 g''16^4 ees'' c'' g' ees' c' g8^0 \clef treble c'''16^4 g''^1 ees''! \hold "1" c''\startTextSpan c''' bes'' | % 13
  aes''8 c'''16 aes'' f'' c'' aes'' f'' c''8 aes''16 f'' c'' aes' f'' c'' | % 14
  aes'8 f''16 c'' aes'\stopTextSpan f' c'' aes' f'8 \clef alto aes'!16 g' f' ees' d' c' | % 15
  bes8 d''16^3 bes' f' d' bes f d8 f''16^4 d''^3 bes'^1 f' d' bes | % 16
  f8 \clef treble bes''16_4 f''_1 d'' bes' f' d'_0 \clef alto bes8^2 d'16 ees' f' d' bes'!^3 aes' | % 17
  g'8 \clef treble bes''16^4 g'' ees'' \hold "1" bes'\startTextSpan g'' ees'' bes'8 g''16 ees'' bes' g' ees'' bes' | % 18
  g'8 \clef alto ees''16 bes'\stopTextSpan g' ees' bes' g' ees'8 aes'16 g' f' ees' d'^0 c'^3 | % 19
  b!8 g16 b d' g'^1 b' d'' g''8 b16^2 d'^0 g'^1 \clef treble b'^1 d'' g'' | % 20
  b''8 d'16_0 g'_1 b' d'' g''^1 b''^3 d'''8^4 b16_2 d'_0 g'_1 b' d'' f'' | % 21
  ees''8 \clef alto c16 ees g c' ees' g' c''8 ees16 g c' ees' g' c'' | % 22
  ees''8 g16 c'^1 ees' g' c'' ees'' g''8 ees''16 c'' g' ees' c' g^0 | % 23
  aes8 ees''16 c'' aes' ees' c' aes g8 ees''16 bes' g' ees' bes g | % 24
  aes8 ees''16 c'' aes' ees' c' aes g8 ees''16 bes' g' ees' bes g | % 25
  aes8 c'16 ees' aes' c'' aes' g' \afterGrace fis'2^\trill( { e'16 fis') } | % 26
  g'8 g16 b d' g'^1 b' d'' g''2 | % 27
  c''8^2 c16 e g c' e' g' c''8 e16 g c' e' g' c'' | % 28
  e''8 g16 c'^1 e' g' c'' e'' g''( e'') c'' g' e' c' g^0 bes^2 | % 29
  a8 c16 f a c' f' a'^0 c''8 f16 a c' f' a'^0 c'' | % 30
  f''8^4 a16^1 c' f' a'^1 c'' f'' a''( f'') c'' a' f'' c'' a' f' | % 31
  d'8_0 d16 fis a d' fis' a' d''8 fis16_\fing "(4)" a d' fis' a' d''^1 | % 32
  fis''8 a16^1 d'^0 fis' a' \hold "1" d''^1\startTextSpan fis'' a''( fis'') d''\stopTextSpan a'^0 fis'_2 d' a c' | % 33
  b8 d16 g b d' g' b' d''8 g16 b d' g'^1 b' d'' | % 34
  g''8 b16^2 d'^0 g'^1 b' d'' g'' f''( e'') d'' c'' b' a' g' f' | % 35
  e'8 c16 e g c' e' g' f'8 f''16^4 d''^3 b' g' d' f' | % 36
  e'8 c16 e g c' e' g' f'8 f''16^4 d''^3 b' g' d' f' | % 37
  e'8 g''16^4 e'' c'' g' e' c' \afterGrace d'2^\trill( { c'16 d') } | % 38
  c'8 c16 e g c' e' g' c''8 e''16 c'' g' e' c' g | % 39
  e8 e16 g c'^1 e' g' c'' e''8 g''16 e'' c'' g' e' c' | % 40
  g8_0 g16 c'_2 e' g' c'' \hold "1" e''^1\startTextSpan \clef treble g''^3 e'' c'''^4 g'' e'' f'' g'' e''\stopTextSpan | % 41
  c''8_3 \clef alto c16 e g(_0 c')_1 e' g' c''2 \bar "|." % 42
}

"viola-10-lower" = \absolute {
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
  s1 | % 12
  s1 | % 13
  \hold "2" s8\startTextSpan s2 s16\stopTextSpan s16 s4 | % 14
  s1 | % 15
  s1 | % 16
  s1 | % 17
  s8. \hold "2" s16\startTextSpan s4.. s16\stopTextSpan s4 | % 18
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
  s1 \bar "|." % 42
}
