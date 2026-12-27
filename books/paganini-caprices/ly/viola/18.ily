\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 47–48 页

"viola-18" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 6/8
  \tempo "Corrente"
  \grace { f16_1_( a_3 } c'4)^\accent^4^\markup \italic "Sul C"\f c8\staccato\accent_( f\staccato\accent a\staccato\accent c'\staccato\accent | % 1
  a8\staccato\accent f\staccato\accent c'\staccato\accent c4\accent) r8 | % 2
  \grace { f16_( a } c'4)^\accent c8\staccato\accent_( f\staccato\accent a\staccato\accent c'\staccato\accent | % 3
  a8\staccato\accent f\staccato\accent c'\staccato\accent c4\accent) r8 | % 4
  \grace { f16_( a } c'4)^\accent c8\staccato\accent_( f\staccato\accent^1 a\staccato\accent^3 c'\staccato\accent^1) | % 5
  f'8^3\f( c'^1 a'^4 f'\f c' a') | % 6
  f'8^3\f( c'^1 a^1 c'^3\f a_1 f_1) | % 7
  \slashedGrace { c8_( } c'4.)^3 r4.\fermata | % 8
  \grace { f16_( a } c'4)^\accent\p c8\staccato\accent_( f\staccato\accent a\staccato\accent c'\staccato\accent | % 9
  a8\staccato\accent f\staccato\accent c'\staccato\accent c4\accent) r8 | % 10
  \grace { f16_( a } c'4)^\accent c8\staccato\accent_( f\staccato\accent a\staccato\accent c'\staccato\accent | % 11
  a8\staccato\accent f\staccato\accent c'\staccato\accent c4\accent) r8 | % 12
  \grace { f16_( a } c'4)^\accent\f c8\staccato\accent_( f\staccato\accent a\staccato\accent c'\staccato\accent^1) | % 13
  f'8^3\f( c'^1 a'^4 f'\f c' a') | % 14
  f'8^3\f( c'^1 a^3 f^1\f c'^3 c) | % 15
  \slashedGrace { a8^1_( } f'4.)^3 r4._\markup \italic "Fine." \bar "||" % 16
  \time 4/4 \barLength 1/2 \tempo "Allegro" f'16^1(\p f''^4) e''\staccato( d''\staccato) c''\staccato bes'\staccato a'^2\staccato_"D" g'\staccato | % 17
  \barLength 4/4 <f' a'>16( <f''^4 a''^2>) <e''^4 g''^2>\staccato( <d'' f''>\staccato) <c''^4 e''^2>\staccato <bes' d''>\staccato <a'^4 c''^2>\staccato <g'^3 bes'^1>\staccato <f'^2 a'^0>\staccato <e'^4 g'^2>\staccato <d'^3 f'^1>\staccato <c'^3 e'^1>\staccato <bes d'>\staccato <a^4 c'^2>\staccato <g^3 bes^1>\staccato <f^3 a^1>\staccato | % 18
  <f a>4^\accent_( <e g>8) r8 g'16^1\downbow( g'') f''\staccato( e''\staccato) d''\staccato c''^2\staccato_"D" bes'\staccato a'\staccato | % 19
  <g' bes'>16( \clef treble <g''^4 bes''^2>\tenuto) <f''^4 a''^2>\staccato( <e'' g''>\staccato) <d''^4 f''^2>\staccato <c'' e''>\staccato <bes'^4 d''^2>\staccato <a'^3 c''^1>\staccato \clef alto <g'^3 bes'^1>\staccato <f' a'>\staccato <e'^4 g'^2>\staccato <d'^3 f'^1>\staccato <c'^3 e'^1>\staccato <bes^2 d'^0>\staccato <a^4 c'^2>\staccato <g^3 bes^1>\staccato | % 20
  <g^4 bes^2>4^\accent_( <f a>8) r8 <a' c''>16\upbow( <f' a'>) <g' bes'>\staccato <gis' b'!>\staccato <a' c''>( <d''^4 f''^2>) <d'' f''>\staccato( <c'' e''>\staccato) | % 21
  <c''^4 e''^2>16( <bes' d''>) <a'^4 c''^2>\staccato( <gis'^3 b'!^1>\staccato) <gis' b'>8( <a' c''>) <a' c''>16( <f' a'>) <g'! bes'!>\staccato <gis'! b'!>\staccato <a' c''>( <d''^4 f''^2>) <d'' f''>\staccato( <c'' e''>\staccato) | % 22
  <c''^4 e''^2>16( <bes' d''>) <a'^4 c''^2>\staccato( <gis'^3 b'!^1>\staccato) <gis' b'>8( <a' c''>) <a^4 c'^2>16_( <f^3 a^1>) <g! bes!>\staccato <gis!^3 b!^1>\staccato <a^4 c'^2>\staccato <bes!^2 d'^0>\staccato_\markup \italic "cresc." <c'^3 e'^1>\staccato <d' f'>\staccato | % 23
  <e'^3 g'^1>16\staccato <f' a'>\staccato <g'^3 bes'^1>\staccato <a' c''>\staccato <bes'^3 d''^1>\staccato <c'' e''>\staccato <d''^3 f''^1>\staccato <e'' g''>\staccato <f'' a''>8 r8 \slashedGrace { g16\noBeam^( } <d''_2 b''!^3>8) r8 | % 24
  \barLength 1/2 \slashedGrace { <c g>16^( } <c''_1 c'''^4>4) r4 \bar "||" % 25
  \continueBar c'16^1\downbow(\p c'') b'!^4\staccato( a'\staccato) g'\staccato f'\staccato e'^1\staccato d'\staccato | % 26
  \barLength 4/4 <c' e'>16( <c''^4 e''^2>) <b'!^4 d''^2>\staccato(_\markup \italic "cresc." <a' c''>\staccato) <g'^3 b'!^1>\staccato <f'^2 a'^0>\staccato <e'^4 g'^2>\staccato <d'^3 f'^1>\staccato <c' e'>( <e'' g''>) <e g>\staccato^( <f a>\staccato) <g bes!>\staccato <a^3 c'^1>\staccato <bes! d'>\staccato <a c'>\staccato | % 27
  <a^4 c'^2>16_( <g bes!>) <g^4 bes^2>_( <f a>) <f a>8_( <e g>) c'16^1\downbow(\p c'') b'!^4\staccato( a'\staccato) g'\staccato f'\staccato e'^1\staccato d'\staccato | % 28
  <c' e'>16( <c''^4 e''^2>) <b'!^4 d''^2>\staccato <a' c''>\staccato_\markup \italic "cresc." <g'^3 b'^1>\staccato <f'^2 a'^0>\staccato <e'^4 g'^2>\staccato <d'^3 f'^1>\staccato <c'^3 e'^1>( <e'' g''>) <e g>\staccato^( <f a>\staccato) <g bes!>\staccato <a^3 c'^1>\staccato <bes d'>\staccato <a c'>\staccato | % 29
  <a^4 c'^2>16_( <g bes>) <g^4 bes^2>_( <f a>) <f a>8_( <e g>) f'16^1\downbow(\p f'') e''\staccato( d''\staccato) c''\staccato bes'^2\staccato a'\staccato g'\staccato | % 30
  <f' a'>16( \clef treble <f''^4 a''^2>) <e''^4 g''^2>\staccato( <d''^3 f''^1>\staccato) <c''^4 e''^2>\staccato <bes'^3 d''^1>\staccato <a'^4 c''^2>\staccato <g'^4_3 bes'^2_1>\staccato <f'^3 a'^1>( <a''^4 c'''^2>) <g''^4 bes''^2>\staccato <f'' a''>\staccato <e''^4 g''^2>\staccato <d'' f''>\staccato <c''^4 e''^2>\staccato <bes' d''>\staccato | % 31
  <a' c''^1>8\staccato \clef alto <f'^2 a'^0>16\staccato( <g' bes'>\staccato) <a'^3 c''^1>( <d''^4 f''^2>) <c'' e''>\staccato( <bes'^4 d''^2>\staccato) <bes' d''>( <a' c''>) <f'^2 a'^0>\staccato <g' bes'>\staccato <a'^4 c''^2>\staccato <a'^3 cis''^1>\staccato <bes'^4 d''^2>\staccato <gis'^3 b'!^1>\staccato | % 32
  <a' c''>16\staccato <g'! bes'!>\staccato_\markup \italic "cresc." <f'^2 a'^0>\staccato <e'^4 g'^2>\staccato <d' f'>\staccato <c'^3 e'^1>\staccato <bes^2 d'^0>\staccato <a^3 c'^1>\staccato <bes d'>8\staccato r8 <c c'^1 bes'^3 e''^2>8\f r8 | % 33
  \barLength 1/2 <f^1 c'^1 a'^2 f''^3>4 r4 \bar ".|:" % 34
  \continueBar d'16^0\downbow(\p d''^3) c''\staccato( bes'\staccato) a'\staccato g'^2\staccato f'\staccato e'\staccato | % 35
  \barLength 4/4 <d' f'>16( <d''^4 f''^2>) <c''^4 e''^2>\staccato( <bes' d''>\staccato) <a'^4 c''^2>\staccato <g' bes'>\staccato <f'^2 a'^0>\staccato <e'^4 g'^2>\staccato <d' f'>8\staccato <e'^3 g'^1>16\staccato( <e'^3 gis'^2>\staccato) <f'^3 a'^1>( <f' d''>) <f' a'>\staccato( <g'! bes'>\staccato) | % 36
  <g' bes'>16( <f' a'>) <d' f'>\staccato( <e' g'>\staccato) <f' a'>( <f' d''>) <f' a'>\staccato( <g' bes'>\staccato) <g' bes'>( <f' a'>) <f' d''>\staccato( <f' a'>\staccato) <f' a'>( <e' g'>) <g' bes'>\staccato( <f' a'>\staccato) | % 37
  <e' g'>16( <d'^0 f'^4>) <d' f'>\staccato( <c'^3 f'^2>\staccato) <c' f'>( <bes f'>) <bes f'>\staccato( <a f'>\staccato) <a f'>( <gis f'>) <gis f'>\staccato( <gis e'>\staccato) <gis e'>( <gis d'>) <gis f'>\staccato( <gis d'>\staccato) | % 38
  \barLength 1/2 a8.^1^( cis'32^3 e'^1) a'8^0\upbow r8 \bar ":|." % 39
  \continueBar f16^1\downbow( f') e'^4\staccato d'\staccato c'\staccato bes\staccato a^1\staccato g^0\staccato | % 40
  \barLength 4/4 <f a>16( <c''^4 ees''^2>) <bes'^4 d''^2>\staccato( <a' c''>\staccato) <g'^3 bes'^1>\staccato <f' a'>\staccato <a' c''>\staccato <g' bes'>\staccato <f' a'>\staccato_\markup \italic "cresc." <ees'^4 g'^2>\staccato <d' f'>\staccato <c'^3 ees'!^1>\staccato <bes^2 d'^0>\staccato <a^4 c'^2>\staccato <g bes>\staccato <f^3 a^1>\staccato | % 41
  <ees a>4^\accent_( <d bes>8) r8 g16^0\downbow( g'^3) f'\staccato( e'!\staccato) d'^0\staccato c'^2\staccato b!\staccato a\staccato | % 42
  <g b!>16( <d''^4 f''^2>) <c''^4 e''^2>\staccato( <b'! d''>\staccato) <a'^4 c''^2>\staccato <g'^3 b'!^1>\staccato <b'^4 d''^2>\staccato <a' c''>\staccato <g'^3 b'!^1>\staccato <f' a'>\staccato <e'^4 g'^2>\staccato <d' f'>\staccato <c'^3 e'^1>\staccato <b! d'>\staccato <a^4 c'^2>\staccato_\markup \italic "cresc." <g b>\staccato | % 43
  <f b!>4^\accent_( <e_1 c'^2>8) r8 <c bes!>16\upbow(\f <g' bes'>) <f' a'>\staccato <e' g'>\staccato <d' f'>\staccato <c' e'>\staccato <bes d'>\staccato <a c'>\staccato | % 44
  <g bes>16\staccato <f^3 a^1>\staccato <e g>\staccato <g bes>\staccato <f a>8_( <a^4 c'^2>) <c bes^1>16\upbow(\p <g'^4 bes'^2>) <f'^4 a'^2>\staccato <e' g'>\staccato <d'^4 f'^2>\staccato <c' e'>\staccato <bes^4 d'^2>\staccato <a c'>\staccato | % 45
  <g^4 bes^2>16\staccato <f a>\staccato <e g>\staccato <g bes>\staccato <f a>8_( <a^4 c'^2>) <bes^1 d'^0>16\upbow( <d'^3 f'^1>) <c'^3 e'^1>\staccato <b!^2 d'^0>\staccato <c' e'>\downbow( <e'^4 g'^2>) <d'^3 f'^1>\staccato\upbow( <cis'^3 e'^1>\staccato) | % 46
  <d'^3 f'^1>16( <f'^4 a'^2>) <e'^4 g'^2>\staccato( <d'^3 f'^1>\staccato) <e'^3 g'^1>( <g'^4 bes'^2>) <f'^4 a'^2>\staccato <e'^3 g'^1>\staccato <f' a'>\staccato <e' g'>\staccato <d'^4 f'^2>\staccato <cis'^3 e'^1>\staccato <d'^3 f'^1>\staccato <bes^4 d'^2>\staccato <a d'>\staccato <gis^3 d'^2>\staccato | % 47
  <a d'>4^\accent_( <a cis'>8) r8 d'16^0\downbow( d''^3) c''\staccato( bes'\staccato) a'^0\staccato g'^2\staccato f'\staccato e'\staccato | % 48
  <d'^3 f'^1>16( <d''^4 f''^2>) <c''^4 e''^2>\staccato( <bes' d''>\staccato) <a'^4 c''^2>\staccato <g' bes'>\staccato <f'^2 a'^0>\staccato <e'^4 g'^2>\staccato <d' f'>( \clef treble <f''^4 a''^2>) <e''^4 g''^2>\staccato( <d'' f''>\staccato) <c''^4 e''^2>\staccato <bes'^3 d''^1>\staccato <a'^4 c''^2>\staccato <g'^3 bes'^1>\staccato | % 49
  <f' a'^0>8 \clef alto <d'^3 f'^1>16\staccato(_\markup \italic "cresc." <e' g'>\staccato) <f'^3 a'^1>( <f' d''>) <f' a'>\staccato( <g' bes'>\staccato) <g' bes'>( <f' a'>) <f' d''>\staccato( <f' a'>\staccato) <f'^4 a'^2>( <e' g'>) <g'^4 bes'^2>\staccato( <f' a'>\staccato) | % 50
  <e'^4 g'^2>16( <d' f'>) <d' f'>\staccato( <c' f'>\staccato) <c' f'>( <bes f'>) <bes f'>\staccato( <a^2 f'^3>\staccato) <a f'>( <gis f'>) <gis^1 e'^2>\staccato( <gis^1 d'^0>\staccato) <a^1 f'^2>( d') <a^1 e'^1>\staccato( cis'^4\staccato) | % 51
  \time 2/4 d8.\downbow^1_( a32 f') d''8\upbow^3 r8_\markup \italic "D.C. La Corrente" \bar "||" % 52
}
