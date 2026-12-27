\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 12 页。

"viola-07-bowings" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." g'8\staccato^\upbow_\downbow( g\staccato) b'\staccato( b\staccato) d''\staccato( d'\staccato) c''\staccato( c'\staccato) \bar "||"
  \mark \markup \small \bold "2." g'8^\upbow_\downbow g16 g b'8 b16 b d''8 d'16 d' c''8 c'16 c' \bar "||"
  \mark \markup \small \bold "3." g'8.\staccato^\upbow_\downbow( g16\staccato) b'8.\staccato( b16\staccato) d''8.\staccato( d'16\staccato) c''8.\staccato( c'16\staccato) \bar "||"
  \mark \markup \small \bold "4." g'16\staccato^\upbow_\downbow( g8.\staccato) b'16\staccato( b8.\staccato) d''16\staccato( d'8.\staccato) c''16\staccato( c'8.\staccato) \bar "||"
  \mark \markup \small \bold "5." g'8^\downbow_\upbow g16^\upbow_\downbow g'^\downbow_\upbow b'8 b16 b' d''8 d'16 d'' c''8 c'16 c'' \bar "||"
  \mark \markup \small \bold "6." g'16^\downbow_\upbow fis^\upbow_\downbow g'8^\downbow_\upbow b'16 b b'8 d''16 d' d''8 c''16 c' c''8 \bar "||"
}

"viola-07" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 4/4
  \tempo "Allegro assai"
  g'8\staccato\accent\upbow\f g\staccato\accent b'\staccato\accent b\staccato\accent d''\staccato\accent d'\staccato\accent^0 c''\staccato\accent c'\staccato\accent | % 1
  b'8^\markup \italic "simile" b a'^4 a g' g fis' fis | % 2
  e'8 e g' g b' b a'^4 a | % 3
  g'8 g fis' fis e' e d'_4 d | % 4
  c'8 c e' e g' g fis' fis | % 5
  e'8 e d'_4 d c' c b' b | % 6
  a'8^4 a c'' c' e'' e' d'' d' | % 7
  c''8 c' b' b a'^4 a g' g | % 8
  fis'8 fis e' e d'_4 d fis' fis | % 9
  g'8 g fis' fis e' e g' g | % 10
  a'8^4 a g' g fis' fis a' a | % 11
  b'8 b a'^4 a g' g b' b | % 12
  c''8_\fing "(1" c' b'_\fing "1)" b a'^4 a c'' c' | % 13
  d''8 d' c'' c' b' b d'' d' | % 14
  e''8 e' c'' c' a'^4 a fis' fis | % 15
  d''8 d' b' b g' g e' e | % 16
  c''8 c' a'^4 a fis' fis d'_4 d | % 17
  b'8 b a'^4 a \hold "3" g'\startTextSpan g g'\stopTextSpan cis | % 18
  fis'8 d a'^4 d d'' d a'^4 d | % 19
  fis'8 d g' d a'^4 d c'' d | % 20
  \hold "1" b'8\startTextSpan g d'' g f''^4 g d'' g | % 21
  b'8\stopTextSpan g a'^4 g g' g f' g | % 22
  e'8 c e'' c c'' c b' c | % 23
  a'8^0 c b' c a'^0 c g' cis | % 24
  fis'8 d'' a'^0 fis' d'_0 d'_4 a fis | % 25
  d1 | % 26
  d8\downbow d'_4 fis fis' a a'^4 d'^0 d'' | % 27
  a8 a'^4 fis fis' d d'_4 fis fis' | % 28
  e8 e' g g' cis'_\fing "(4)" cis'' e' e'' | % 29
  cis'8 cis'' g g' e e' g g' | % 30
  fis8_\fing "(4)" fis' a a' c'! c''! a a' | % 31
  fis8 fis' e e' d d'^4 c' c'' | % 32
  b8 b' a a'^4 g g' f' f''^4 | % 33
  d'8^0 d''^3 b b' g g' \hold "2" b^2\startTextSpan f'^1\stopTextSpan | % 34
  c8 e' c gis' c a'^4 cis g' | % 35
  d8 fis' d ais'^4 d b'^4 dis a'^4 | % 36
  e8^1 g' e b'^4 e c''^4 e b'^4 | % 37
  fis8^1 a' fis cis''^4 fis d''^4 fis c''^3 | % 38
  g8^0 bes'^1 bes d'' g bes' bes d'' | % 39
  a8 c'' fis a'^4 d fis' fis a'^4 | % 40
  g8 bes' bes d'' g bes' bes d'' | % 41
  a8 c'' fis a' d fis' fis a' | % 42
  g8 bes' g^0 d''^1 g g''^4 g f''( | % 43
  ees''8) c'^3 ees'' bes ees'' a ees'' g(^0 | % 44
  f8)^2 a' f c'' f f'' f ees''( | % 45
  d''8) bes^2 d'' a d'' g^0 d'' f( | % 46
  ees8) g' ees bes' ees ees'' ees d''( | % 47
  c''8) a c'' g c'' fis!^4 c'' ees( | % 48
  d8) fis' d a'^4 d d'' d c''( | % 49
  bes'8) bes d'' d'^0 bes' bes a'^4 a | % 50
  g'8 g bes' bes g' g f' f | % 51
  ees'8 ees ees' ees d'_4 d cis' cis | % 52
  d1_1 \bar "|." % 53
}
