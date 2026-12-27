\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 17–20 页（PDF 第 24–27 页）

"viola-05" = \absolute {
  \clef alto \key d \minor \numericTimeSignature
  \hiddenTime 11/8 d4\fermata\downbow( f32[ a d'^1 f' \clef treble a' d''^1 f'' a'']) d'''4\upbow c'''32^4[( bes''! a'' g'' f''^3 e'' d'' cis''!^2 bes'! a'^0 g' f' \clef alto e' d' cis'!^4 bes!^2 a g f e]) | % 1
  \hiddenTime 47/32 d4\fermata\upbow f32\downbow[( a d'^1 f' \clef treble a' d''^1 f'' a'' d'''^3]) f'''4^4\upbow e'''32^4\downbow[( d''' cis'''!^3 bes''! a'' g''^4 f'' e'' d'' cis''!^2 bes'! a' g' f' \clef alto e' d' cis'!^4 bes!^2 a g f e]) | % 2
  \hiddenTime 25/16 d4\fermata\upbow f32\downbow[( a d'^1 f' \clef treble a' d'' f'' a'' d'''^1 f'''^3]) a'''4^4\upbow g'''32^4\downbow[( f''' e''' d''' cis'''!^3 bes''! a'' g''^4 f'' e'' d'' cis''!^2 bes'! a' g' f' \clef alto e' d' cis'!^4 bes!^2 a g f e]) | % 3
  \hiddenTime 27/16 d4\fermata\upbow f32\downbow[( a d'^1 f' \clef treble a' d''^1 f'' a'' d'''^1 f'''^2 a'''^3]) d''''4^4\upbow c''''32^4\downbow[( bes'''! a''' g''' f'''^3 e''' d''' cis'''!^3 bes''! a'' g''^4 f'' e'' d'' cis''!^2 bes'! a' g' f' \clef alto e' d' cis'!^4 bes!^2 bes a g f]) | % 4
  \hiddenTime 1/1 d4\fermata\upbow ees!32^2\downbow[( e!^2 f^3 fis!^4 g^0 gis!^1 a^2 bes^1 b!^2 c'^3 cis'!^4 d'^0 ees'!^1 e'!^2 f'^1 fis'!^2 g'^3 gis'!^4 a'^0 bes'^1 b'!^2 c''!^1 cis''!^2 d''^3]) | % 5
  \hiddenTime 23/32 cis''!32^2\upbow[( c''!^1 b'!^2 bes'!^1 aes'!^0 gis'!^4 g'!^3 fis'!^2 f'!^1 e'^2 ees'!^1 d'^0 cis'!^4 c'!^3 b!^2 bes!^1 a^2 aes!^1 g^0 fis!^4 f!^3 e^2 ees!^2]) | % 6
  \hiddenTime 2/4 d4_1\downbow <a f' d''>\staccato\upbow \bar "||" % 7
  \time 4/4 \tempo "Agitato" d16 f\staccato^2 a\staccato^4 f\staccato e\staccato^1 g\staccato a\staccato g\staccato f\staccato d'\staccato c'\staccato bes\staccato a\staccato^1 g\staccato f\staccato e\staccato | % 8
  d16_\markup \italic "simile" f^2 a^4 f e g a g f d' c' bes a^1 g f e | % 9
  d16 fis!^3 a^4 fis d g_0 bes g c e^3 bes^2 e c f! a f | % 10
  cis!16^1 e^3 bes^2 g f d d' gis! a cis'! e' a'^1 cis''! e'' g''!^3_\fing "(3" a''^4_\fing "4)" | % 11
  d'16 f' a' f' e' g' a' g' f' d'' c'' bes' a' g' f' e' | % 12
  d'16 f' a' f' e' g' a' g' f' d'' c'' bes' a' g' f' e' | % 13
  d'16 fis'! a' fis' d'' c'' bes' a' fis' g' e'' d'' c'' bes' a' g' | % 14
  f'!16 e' d' c' b! c' d' bes! a c' f' a g bes e' g | % 15
  f16^3_\fing "(1" a d' f e^2_1 g c' e d_\fing "1)" f bes d des! f bes des | % 16
  c16 e_3 bes e f_3 a c' f' g bes e' g' a c' f' a' | % 17
  bes16^1 d' f' bes' b!^2 aes'!^4 f'^1 d'^0 c'^2 c''^4 a'!^3 f' c' bes'! g' e'^1 | % 18
  f'16^1 f''^4 e''^4 d'' c'' bes' a' f' bes' e'' d'' c'' b'! a' gis'!^4 e' | % 19
  a'16^0 d'' c'' bes' a' g' fis'! d' g' c'' bes' a' g' f'! e' c' | % 20
  f'16 bes'^4 a'^4 g' f' e' d'^0 c' b!^3 d'^0 f'^2 aes'! b'! d'' f''^4 b' | % 21
  f''16 c'' a' f' c' a f c e'' c'' g' e' c' g e c | % 22
  f16^2 f''^4 e''^3 ees''!^2 d''^1 des''!^3 c''^2 b'!^1 bes'!^1 a'^0 aes'!^4 g'^3 ges'!^2 f'^1 e'!^2 ees'!^1 | % 23
  d'16^0 des'!^4 c' b! bes!_1 a_2 aes!_1 g_0 f a! des' c' e c' bes g | % 24
  f16_2 a c f e c' bes g_0 f_2 a c f e c' bes g_0 | % 25
  \ending "1." f16_2 a g f e bes_4 g_3 e_1 d f e d cis! g^4 e cis \bar ":|." \endingStop | % 26
  \ending "2." f16_3 c' a f ees! c' a ees d bes f d c a ees! c | \endingStop % 27
  d16 bes'^4 f'^1 d' c' a' fis'! c' bes g' d' bes a^1 fis' c' a | % 28
  bes16 g' d'^4 bes^2 aes! f'! d'^4 aes g ees'! bes g f d'_4 aes! f | % 29
  g16^0 ees''!^4 bes' g' f' d'' b'! f' ees'! c'' g' ees' d' b' f' d' | % 30
  ees'!16^2 c'' g' ees' des'! bes' g' des' c'^2 aes'! ees' c' bes g' des' bes | % 31
  c'16 aes''!^4 ees''!^1 c'' bes'^2 g''^3 e''! bes' aes'!^1 f''^2 c'' aes' g'^1 e''!^2 bes' g' | % 32
  f'16^1 f''^4 e''^3 ees''!^2 d''^1 des''!^3 c''^2 b'!^1 bes'!^1 a'^0 aes'!^4 g'^3 ges'!^2 f'^1 e'^2 ees'!^1 | % 33
  d'16^0 cis'!^4 c'!^3 b!^2 bes!^1 a^2 aes!^1 g^0 f aes! des'! c' e c' bes g | % 34
  f16 des''!^2 c''^1 ces''!^2 bes'^1 a'^0 aes'!^4 g'^3 ges'!^2 f'^1 e'^2 ees'!^1 d'!^0 des'!^4 c'^3 b!^2 | % 35
  bes16_1 a_2 aes!_1 g_0 ges!_4 f_3 fes!_2 ees!_2 des! f!_"※) 手稿是 此音：不同其它版本是降E" bes aes! c aes ges! ees | % 36
  des!16 des'! aes! f^4 d!^2 ces'!^3 aes f^4 ees!^1 ees'! bes ges!^4 e!^2 des'!^4 bes g!_\fing "(0)" | % 37
  f16_1 f' c' aes! ges! ees'! c'_2 ges_3 f_\fing "(2)" c'^3 a!_1 f' c' a' f' ees''! | % 38
  des''!16 bes' f' des'! a bes des' bes aes! ges! f ees! d'!^0 ees'! ges'! ees' | % 39
  des'!16 c' bes aes! g'^1 aes'! c'' aes' des''!^4 aes'^2 f' des' c'_2 des' ces'! aes | % 40
  ges!16 bes des'! bes aes! ces'! des' ces' bes ges'! f' ees'! des'! ces'! bes aes | % 41
  ges!16 bes des'! bes ges^2 des' fes'! des' g!^3 des'^2 fes' des' aes! ces'! fes' ces' | % 42
  aes!16 c'! ees'! c' bes des'! ees' des' c'^2 aes'! g' f' ees' des' c' bes | % 43
  aes!16 c' ees'! c' aes^1 ees' ges'! ees' a!^2 ees' ges' ees' bes^1 des'! f' des' | % 44
  ces'!16 aes'! f' ces' bes bes' ges'! ees'! des'!^2 bes' g'! des' ces' ces''! aes'! ees'! | % 45
  b!16^2 a' fis'! dis'!^4 c' a fis! dis! e gis! b e' gis'!^1 b'! e'' gis''! | % 46
  aes!16^1 ges'! ees'! c' aes ges! ees! c des! fes! aes des'!^3 fes'!^1 aes'!^3 des''!^2 e''^4 | % 47
  a!16^1 cis'! e' cis' b! d' e' d' cis' e' a' e' d' f' a' f' | % 48
  dis'!16^1 fis'!^3 b'! fis' e'^1 gis'!^3 b' gis' eis'! gis' cis''! gis' fis'^2 a'^0 d''! a' | % 49
  gis'!16 b'! e'' b' a'^0 cis''! e'' cis'' a' c''! dis''!^4 c'' gis'!^3 b' e'' b' | % 50
  g'!16 bes' cis''! bes' fis'! a' d'' a' f'!^2 aes'! b'! aes' e' g' c''! g' | % 51
  ees'!16 ges'! a'!^0 ges' d' f' bes' f' d' f' gis'!^4 f' cis'!^3 e'! a'^4 e' | % 52
  c'!16 ees'! fis'! ees' b! d'^0 g' d' bes! d' g' d' bes d' gis'!^4 d' | % 53
  a16 cis'!^1 e' a' cis''!^1 e'' a'' cis'''! bes'!^1_"D" d'' g'' d'' bes' d'' gis''! d'' | % 54
  a'16^1 cis''!^1 e'' a'' \clef treble cis'''!^1 e'''^3 a'''^4 cis''''!^0^4 d''^1_"D" f''^3 a''^1 f'' e'' g'' a'' g'' | % 55
  f''16 d''' c''' bes'' a'' g''^4_"D" f'' e'' d'' f'' a'' f'' e'' g'' a'' g'' | % 56
  f''16 d''' c''' bes'' a''^2 g'' ges''! d'' g''! c''' bes'' a''^3 g'' f'' e'' c'' | % 57
  f''16 bes'' a''^4 g'' f'' e'' d'' bes' e'' a'' g'' f'' e''^2 d'' cis''! a' | % 58
  d''16 g'' f'' e''^3_\fing "(2" d'' c'' bes' a' gis'!^3_2 f''^4_3 d''^3_1 b'!^1_\fing "1)" gis'^4 f' d' gis! | % 59
  \clef alto f''16^4 d''^3 a'^0 f' d' a f d e'' cis''! g' e' cis'! g e cis! | % 60
  d16 d'' cis''!^2 c''!^1 b'!^2 bes'!^1 a'^0 gis'!^4 g'!^3 fis'!^2 f'!^1 e'^2 ees'!^1 d'^0 cis'!^4 c'!^3 | % 61
  b!16 bes! a gis! g! fis!^4 f!^3 e d f bes a cis!^1 a^2 g^0 e^2 | % 62
  d16 f e^1 g f a cis! e^2 d f e g f a cis e | % 63
  d16 f e g f a cis! e d f e g f a cis e | % 64
  \hiddenTime 11/8 \tempo "Magiore" d4\fermata\downbow( fis!32[ a d' fis'! \clef treble a' d'' fis''! a'']) d'''4 cis'''!32\downbow[( b''! a'' g'' fis'' e'' d'' cis''! b'! a' g' f'! \clef alto e' d' cis'! b! a g fis! e]) | % 65
  \hiddenTime 47/32 d4\fermata\upbow fis!32\downbow[( a d'^1 fis'! \clef treble a' d'' fis''! a'' d''']) fis'''!4^4\upbow e'''32\downbow[( d''' cis'''! b''! a'' g'' fis''! e'' d'' cis''! b'! a' g' fis'! \clef alto e' d' cis'! b! a g fis! e]) | % 66
  \hiddenTime 25/16 d4\fermata\upbow fis!32\downbow[( a d' fis'! \clef treble a' d'' fis''! a'' d''' fis'''!]) a'''4\upbow g'''32\downbow[( fis''' e''' d''' cis'''! b''! a'' g'' fis'' e'' d'' cis''! b'! a' g' fis' \clef alto e' d' cis'! b! a g fis! e]) | % 67
  \hiddenTime 27/16 d4\fermata\upbow fis!32\downbow[( a d' fis'! \clef treble a' d'' fis''! a'' d''' fis'''! a''']) d''''4\upbow cis''''!32\downbow[( b'''! a''' g''' fis'''! e''' d''' cis'''! b''! a'' g'' fis''! e'' d'' cis''! b'! a' g' fis'! \clef alto e' d' cis'! b! a g fis e]) | % 68
  \hiddenTime 1/1 d4\fermata\upbow ees!32^2\downbow[( e!^2 f^3 fis!^4 g^0 gis!^1 a^2 bes^1 b!^2 c'^3 cis'!^4 d'^0 ees'!^1 e'!^2 f'^1 fis'!^2 g'^3 gis'!^4 a'^0 bes'^1 b'!^2 c''!^1 cis''!^2 d''^3]) | % 69
  \hiddenTime 23/32 cis''!32^2\upbow[( c''!^1 b'!^2 bes'!^1 aes'!^0 gis'!^4 g'!^3 fis'!^2 f'!^1 e'^2 ees'!^1 d'^0 cis'!^4 c'!^3 b!^2 bes!^1 a^2 aes!^1 g^0 fis!^4 f!^3 e^2 ees!^2]) | % 70
  \hiddenTime 2/4 d4_1\downbow <a f' d''>\staccato\upbow \bar "|." % 71
}
