\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 77–78 页。

"viola-41" = \absolute {
  \clef alto \key bes \major \numericTimeSignature \time 4/4
  \tempo "Adagio"
  \voiceOne
  bes1\downbow^1 | % 1
  g'2. <des' g'>4 | % 2
  <d'! f'^1>4.( <c' ees'^1>16 <bes! d'>) \grace { \stemDown f8 _( \stemUp } \afterGrace ees'2)^\trill _( { <bes d'>32 <d' f'> <c' ees'>) } | % 3
  \voiceOne \grace { \stemDown g8_4 _( \stemUp } <bes d'>2.) <bes d'>8( ees') | % 4
  \voiceOne f'4( bes'8^4 a'^4) a'4.( g'8) | % 5
  f'4( bes'8 a') a'4.( g'8) | % 6
  \oneVoice \stemUp \slurDown <d bes g'>8[( f']) <d bes bes'^4>[( a']) <ees_1 bes a'^3>[( g']) <e_1 c' c''^4>[( bes']) | % 7
  \voiceOne \oneVoice \stemUp \slurUp <f_1 c' bes'^3>4.( c''8) a'2 | % 8
  \voiceOne bes1^1 | % 9
  g'2. <des' g'>4 | % 10
  <d'! f'^1>4.( <c' ees'^1>16 <bes! d'>) \grace { \stemDown f8 _( \stemUp } \afterGrace ees'2)^\trill _( { <bes d'>32 <d' f'> <c' ees'>) } | % 11
  \voiceOne \grace { \stemDown g8_4 _( \stemUp } <bes d'>2.) d'8.( d'16\staccato) | % 12
  \voiceOne d'4^0( ees'8 d') <bes d'>4( g') | % 13
  <a g'>4( <d' fis'>8 <c' a'>) <bes a'^4>4( g'8^2 bes') | % 14
  <c' bes'>4( <c' a'>) <d' a'^0>( g'8 f') | % 15
  <g f'>4~( <g f'>16 e' g' f') <g e'>2 | % 16
  bes'2. bes'4 | % 17
  bes'4^1( \grace { c''32 bes' a' bes' } d''!8 c'') bes'2 | % 18
  bes'2. bes'4 | % 19
  bes'4^1( \grace { c''32 bes' a' bes' } d''!8 c'') bes'2 | % 20
  a'4^3( bes'8 a') <cis' a'^3>4( g'^1) | % 21
  <d d' g'^3>8_\=1( ^( <d' f'> <e'^3 g'^1> <f' a'>) \=1) <g'^4 bes'^2>2 | % 22
  <f'^3 a'^1>4~( \plainTriplets \tuplet 6/4 { <f' a'>16 <g' bes'> <f' a'> <e'^3 g'^1> <f' a'> <d' f'>) } \numberedTriplets \afterGrace g'2^\trill( { f'16^1) } | % 23
  f'1 | % 24
  d''2. <aes' d''>4 | % 25
  <a'! c''^1>4.( <g' bes'^1>16 <f'! a'>) \grace { \stemDown c'8 _( \stemUp } \afterGrace bes'2)^\trill _( { <f' a'>32 <a' c''> <g' bes'>) } | % 26
  \voiceOne \grace { \stemDown d'8 _( \stemUp } <f' a'>2.) a'8( bes') | % 27
  \voiceOne <f' c''>4( d''8 c'') <ees'! c''>4( d''8 c'') | % 28
  <d' c''>2. <d' bes'^1>4 | % 29
  <ees' aes'^2>4( bes'8 c'') g'4( \afterGrace fis'^\trill { e'16 fis') } | % 30
  s4 a\upbow( bes c') | % 31
  \slurDown r4( a') \slurUp bes'8( c'' d''4^4^0) | % 32
  \voiceOne \slurDown r4( g') \slurUp a'8( bes'^3 c''4^4) | % 33
  \voiceOne r8( f' g' a') bes'^4( a'^4 g' f') | % 34
  \oneVoice \stemUp \slurUp <c bes ees'>8[( g']) <f a f'>[( ees']) <g bes d'>[( f']) <ees g ees'>[( <bes d'>]) | % 35
  \voiceOne <bes d'>4.( ees'8) <a^4 c'^2>2 | % 36
  c'1^2 | % 37
  <c' f'>4( d'8^4 a!) r( aes'^4 g' f'^1) | % 38
  ees'4^4 ees'2.^1 | % 39
  <ees' aes'^2>4( f'8 c') r( c''^4 bes' aes'^1) | % 40
  g'4^1( aes') r8( f'' g'' f'') | % 41
  ees''4( aes'') d''^2( ees''8 d'') | % 42
  c''4^2( f''^4) bes'2 | % 43
  s8 bes'^4( aes'^3 g') <d'^3 f'^1>4 <ees' g'^2>8 s | % 44
  <ees'^3 g'^1>4~( \plainTriplets \tuplet 6/4 { <ees' g'>16 <f' aes'> <ees' g'> <d'^3 f'^1> <ees' g'> <c'^3 ees'^1>) } \numberedTriplets \grace { \stemDown bes8_1( \stemUp } \afterGrace f'2)^\trill( { ees'8^1) } | % 45
  \voiceOne \oneVoice \stemDown ees'2. r4 | % 46
  \voiceOne ges'2.^2 ges'4 | % 47
  r4( c'') c''8( des'' ees''4) | % 48
  ees''4.( des''8) des''2 | % 49
  r4 c'( des' ees') | % 50
  r4( c'') des''8( ees''^2 f''4) | % 51
  r4 aes( bes c') | % 52
  r4( aes') bes'8( c'' des''4^4) | % 53
  \oneVoice \stemUp \slurDown <ees_2 des' ges'^3>4( ces'8 bes) \stemDown \slurUp <f a!>( ges'^4 f'^4 ees') | % 54
  \voiceOne ees'4( des'8 ees') f'2^1 | % 55
  f'4^2( ees'8 d'!) ees'4( e') | % 56
  \oneVoice \stemUp <f a f'>2. r4 | % 57
  \voiceOne r4 cis' ^\upbow^3( d'^4 bes) | % 58
  bes4( a f') <c' ees'> | % 59
  <c' d'>4( <bes d'>8 <c' ees'>) <d' f'>2 | % 60
  \oneVoice \stemUp \slurDown f8( <b g'> f <d' f'>) f( <c' ees'> f <bes g'>) | % 61
  \voiceOne <f a>8 _( g' f' ees') <bes d'>4( <des' e'^1>) | % 62
  <d'! f'>4( <c' ees'!>8 <bes d'>) \afterGrace c'2^\trill^1 _( { bes16_1) } | % 63
  bes1 | % 64
  g'2. <des' g'>4 | % 65
  <d'! f'^1>4.( <c' ees'^1>16 <bes! d'>) \grace { \stemDown f8 _( \stemUp } \afterGrace ees'2)^\trill _( { <bes d'>32 <d' f'> <c' ees'>) } | % 66
  \voiceOne <bes d'^0>2. <bes d'>8( ees') | % 67
  f'4( bes'8^4 a'^4) a'4.( g'8) | % 68
  f'4( bes'8^4 a'^4) a'4.( g'8) | % 69
  f'4( g'8 aes') g'4 s | % 70
  g'4^2( a'!8 bes') bes'( a' g' f') | % 71
  f'4^2 g'8^2( a'16 bes') d'4^0 ees'8( c'^3) | % 72
  bes1^1 | % 73
  r4 bes' a' aes' | % 74
  g'4^3( ges'^2) <bes f'^2>( <c' ees'>) | % 75
  <bes d'>4.( <c' ees'>8) \grace { <bes^4 d'^2> _( } \afterGrace c'2^\trill { bes8^1) } | % 76
  bes1 | % 77
  r4 bes' a' aes' | % 78
  g'4^3( ges'^2) <bes f'^2>( <c' ees'>) | % 79
  <bes d'>4~( \plainTriplets \tuplet 6/4 { <bes d'>16 <c' ees'> <bes d'> <a_3 c'_1> <bes d'> <g_0 bes>) } \numberedTriplets \afterGrace c'2^\trill\fermata _( { bes8^1_\fing "(4") } | % 80
  bes1\fermata_\fing "3)" \bar "|." % 81
}

"viola-41-lower" = \absolute {
  \key bes \major \numericTimeSignature \time 4/4
  \voiceTwo
  r4 fis ^\upbow_3( g f_2) | % 1
  ees8 s s4 s e8 s | % 2
  f8_2 s s4 \clearScript c'2_\trill | % 3
  s2. g8 s | % 4
  d8 s s4 ees8 s s4 | % 5
  d8 s s4 ees8 s s4 | % 6
  s1 | % 7
  s1 | % 8
  r4 fis( g f) | % 9
  ees8 s s4 s e8 s | % 10
  f8 s s4 \clearScript c'2_\trill | % 11
  s2. d'8.( d'16\staccato) | % 12
  fis8_4 s s4 g8( s g bes) | % 13
  d8 s s4 g8_1_3 s s4 | % 14
  e8 s f! s g s s4 | % 15
  c8 s s4 c8 s s4 | % 16
  \slurUp r4( fis' g') <des' f'>8 s | % 17
  \voiceTwo <c'_4 e'_2>8 s s4 s2 | % 18
  \slurUp r4( fis' g') <des' f'>8 s | % 19
  \voiceTwo <c'_4 e'_2>8 s s4 s2 | % 20
  f8_2_2 s s4 e8_2_1 s s4 | % 21
  s2 c!8 s s4 | % 22
  c8 s s4 c8 s s4 | % 23
  r4 cis'_3( d'_4 c'_2) | % 24
  bes8 s s4 s b8 s | % 25
  c'8_2 s s4 \clearScript g'2_\trill | % 26
  s2. <d' f'>8 s | % 27
  a8 s s4 g8 s s4 | % 28
  fis8_1 s s2 g8_0 s | % 29
  c8 s s4 <d a!>8 s s4 | % 30
  g4 g2. | % 31
  f!4_1 s f8 s s4 | % 32
  ees4_1 s ees8 s s4 | % 33
  d8 s s4 d8 s s4 | % 34
  s1 | % 35
  f8 s s4 s2 | % 36
  r4 aes_4( g f8 ees) | % 37
  d8 s s4 g s | % 38
  c4 \slurUp c'_3( bes aes8 g) | % 39
  \voiceTwo f8_1 s s4 bes8 s s4 | % 40
  s2 d'8 s s4 | % 41
  <c' bes'>8 s <c' aes'> s <bes_1 aes'_3> s <bes g'> s | % 42
  <aes_1 g'>8 s <aes f'> s g s s4 | % 43
  <aes_4 c'_2>8 s c' s bes4_4 ees8_1( g_3) | % 44
  bes8_4 s s4 \clearScript d'2_\trill | % 45
  s1 | % 46
  r4 ees'8( des' c'4_3 bes_1) | % 47
  a!8 s r4 a8 r s4 | % 48
  <bes f'>8 s s4 s2 | % 49
  bes1_4 | % 50
  aes4 s aes8 s s4 | % 51
  ges1_4 | % 52
  f4_1 s f8 s r4 | % 53
  s1 | % 54
  bes8 s s4 \slurUp <aes_4 c'_2>8( c'[ des' c')] | % 55
  \voiceTwo ges8_2_4 s s4 s <ges bes>8 s | % 56
  s1 | % 57
  \clearScript f1^2 _\downbow | % 58
  f4 s s f8 s | % 59
  f8 s s4 f8 s s4 | % 60
  s1 | % 61
  s2 g8 s ges_3 s | % 62
  f8 s s4 \clearScript a2_\trill_3 | % 63
  r4 fis_3( g f_2) | % 64
  ees8 s s4 s e8 s | % 65
  f8_2 s s4 \clearScript c'2_\trill | % 66
  g8 s s4 s g8 s | % 67
  d8 s s4 ees8 s s4 | % 68
  d8 s s4 ees8 s s4 | % 69
  d8 s s4 ees8 s s4 | % 70
  e8 s s4 <ees c'>8 s s4 | % 71
  <d bes>8 s <ees bes> s <f_3 bes> s <f a_2> s | % 72
  r4 bes ^\upbow_4( a!_4 aes_4) | % 73
  g8 s ges s f s f s | % 74
  e8_2 s ees_1 s d_1 s ees s | % 75
  f8 s s4 \clearScript a2_\trill | % 76
  r4 bes ^\upbow_4( a_4 aes_4) | % 77
  g8 s ges s f s f s | % 78
  e8_2 s ees_1 s d_1 s ees s | % 79
  f8 s s4 \clearScript a2_\trill | % 80
  s1 \bar "|." % 81
}

"viola-41-middle" = \absolute {
  \key bes \major \numericTimeSignature \time 4/4
  \voiceThree
  s1 | % 1
  bes4( b c') s | % 2
  s1 | % 3
  s1 | % 4
  bes2 bes | % 5
  bes2 bes | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  bes4( b c') s | % 10
  s1 | % 11
  s1 | % 12
  \voiceFour c'2 s | % 13
  s1 | % 14
  s1 | % 15
  s1 | % 16
  s1 | % 17
  s1 | % 18
  s1 | % 19
  s1 | % 20
  \voiceThree c'2 s | % 21
  s1 | % 22
  \voiceFour s2 \clearScript e'_\trill | % 23
  s1 | % 24
  \voiceThree \voiceFour \slurUp f'4( fis' g') s | % 25
  s1 | % 26
  s1 | % 27
  s1 | % 28
  s1 | % 29
  s1 | % 30
  s1 | % 31
  \voiceThree \voiceFour \clearScript d'2^2 d'4 s | % 32
  \voiceThree \voiceFour \clearScript d'2^3 c'4 s | % 33
  \voiceThree \voiceFour \clearScript c'2^3 \voiceThree bes | % 34
  s1 | % 35
  s1 | % 36
  s1 | % 37
  \voiceThree s2 b | % 38
  s1 | % 39
  s2 d'8 s s4 | % 40
  \voiceFour ees'2_3 bes' | % 41
  s1 | % 42
  \voiceThree s2 f'4( ees'8 d') | % 43
  s1 | % 44
  s1 | % 45
  s1 | % 46
  s1 | % 47
  \voiceFour \clearScript ges'2^3 f' | % 48
  s1 | % 49
  s1 | % 50
  \voiceThree \voiceFour \clearScript f'2^2 f'4 s | % 51
  s1 | % 52
  \voiceThree \voiceFour \clearScript des'2^2 des'4 s | % 53
  s1 | % 54
  s1 | % 55
  \voiceThree bes2 s | % 56
  s1 | % 57
  s1 | % 58
  ees'2 s | % 59
  s1 | % 60
  s1 | % 61
  s1 | % 62
  s1 | % 63
  s1 | % 64
  bes4( b c') s | % 65
  s1 | % 66
  s1 | % 67
  bes2 bes | % 68
  bes2 bes | % 69
  bes2 \slurUp bes4( \stemDown c'8 des') | % 70
  \voiceThree \voiceFour c'2 s | % 71
  s1 | % 72
  s1 | % 73
  \voiceThree bes1 | % 74
  bes2 s | % 75
  s1 | % 76
  s1 | % 77
  bes1 | % 78
  bes2 s | % 79
  s1 | % 80
  s1 \bar "|." % 81
}
