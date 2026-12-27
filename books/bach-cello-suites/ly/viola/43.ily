\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 24–25 页

"viola-43" = \absolute {
  \clef alto \key ees \major \numericTimeSignature \time 3/4 \partial 8
  \voiceOne
  \oneVoice ees'8^4\upbow\f | % 0
  ees'8 bes c' aes f d' | % 1
  ees'4( ees16) d'^3( ees' f' g' f' g' a') | % 2
  bes'8 f' g' ees' c' a' | % 3
  bes'4( bes8\>) aes!_1^\trillParen(\=1( g\=1) ees'\staccato) | % 4
  \tuplet 3/2 4 { aes8\p( bes c') c'^2( d' ees') f'( g' aes') } | % 5
  \tuplet 3/2 4 { g8_0( aes bes) bes( c' d') ees'( f' g') } | % 6
  \plainTriplets \tuplet 3/2 4 { f'8( g' aes') g'( f' ees') bes ees'( d') } | % 7
  ees'4\>( ees16\!) bes^1\p( c' d' ees' d' ees' f') | % 8
  g'8[ ees'] g'[ d'] c'[ bes'] | % 9
  a'4^3( ees16^1) c'^1\mp( d' ees' f' ees' f' g') | % 10
  a'8 f' a' ees' d' c'' | % 11
  bes'4^3( d16\upbow) d'\downbow^0\mf( ees' f' g' f' g' a') | % 12
  bes'8 g' bes' f' ees' d'' | % 13
  c''8 a' c'' g' f' ees'' | % 14
  d''8 bes' d''^2 a' g' f'' | % 15
  ees''8 c'' ees'' a'^0_\markup \italic "dim." f'^2 ees'' | % 16
  d''8 bes' d'' g' ees' c''\upbow | % 17
  <f' a'>4\mp~ \numberedTriplets \tuplet 3/2 4 { a'8 f'( g' a' bes' c'') } | % 18
  <ees' c''>4~ \tuplet 3/2 4 { c''8 a'_\markup \italic "cresc."( bes' c'' d''^1 ees'') } | % 19
  <c'^1 a'^3 ees''^2>4~ \plainTriplets \tuplet 3/2 4 { ees''8 c''^4( d'' ees'' f'' g'') } | % 20
  <a' g''>4\f f''8( ees'' d''^3_\fing "(2)" c'') | % 21
  d''8 bes' ees'_\fing "(1)" c'' f'^1 a' | % 22
  bes'4\>( bes16\!) bes'\mf( a' g' f' g' f' ees') | % 23
  \numberedTriplets \tuplet 3/2 4 { d'8\tenuto\downbow bes\upbow( c' d' ees' f') f'( g' a') } | % 24
  bes'8\upbow d'^3 \voiceOne c'4.^\trillParen\upbow( bes8) | % 25
  \oneVoice \barLength 5/8 bes2 r8 \bar ":|.|:" % 26
  \continueBar \partial 8 f'8^2\upbow\f | % 27
  \barLength 3/4 f'8 d' g' ees' a^1 f' | % 28
  d'4^4( bes8) c'16^1( d' ees' d' ees' f') | % 29
  g'8 ees'^1 aes'! f' b^3 g'^4 | % 30
  ees'4^1\trill\>( c16\upbow\!) g'\downbow^1\p( a' b' c'' b' c'' d'') | % 31
  ees''8 d'' ees'' c'' ees'' bes'! | % 32
  ees''8 aes'! ees'' g' f'^1 ees'' | % 33
  d''8 c'' d'' bes' d'' aes' | % 34
  d''8 g' d'' f' ees'^1 d'' | % 35
  c''8_\markup \italic "cresc." bes' c'' aes' c'' g' | % 36
  c''8 f' c'' ees' d' f' | % 37
  aes'8^2 g' aes' f' aes' ees' | % 38
  aes'8 d'^3 aes' c' b^2 d'^0 | % 39
  f'8 ees' f' d'^4 f' c' | % 40
  f'8 b^3 f' a g b'\upbow\f | % 41
  c''8 ees'' f' d'' g'^1 b' | % 42
  c''4\>( c16\upbow\!) g^0\p( a b c' b c' d') | % 43
  e'16( d' e' f'^1 g' f' g' aes'!) bes'!( aes' bes' g') | % 44
  \tuplet 3/2 4 { aes'8( g' f') f'^2( ees' d') d'^4( c' bes) } | % 45
  bes16( c' d' ees' f' ees' f' g') aes'( g' aes' f') | % 46
  \tuplet 3/2 4 { g'8( f' ees') ees'^4( d' c') c'^3( bes aes) } | % 47
  aes8 c''16^4\downbow\mp( bes' aes' bes' aes'_\markup \italic "cresc." g' f'^2 g' f' ees') | % 48
  d'16( ees' d' c' bes c' bes aes g aes g f) | % 49
  ees8\tenuto\f ees''\staccato bes'16( aes' g' f') ees'8\staccato( bes\staccato) | % 50
  g8\staccato des''\staccato bes'16( aes' g' f') ees'8\staccato( des''\staccato) | % 51
  aes8\staccato des''\staccato c''16( bes' aes' g') f'8\staccato( c''\staccato) | % 52
  g8\staccato c''\staccato bes'16( aes' g' f') e'8\staccato( bes'\staccato) | % 53
  f8\staccato bes'\staccato aes'16( g' f' ees'!) d'8\staccato( aes'\staccato) | % 54
  ees8\staccato aes'\staccato g'16_\markup \italic "dim."( f' ees' d') ees'8\staccato g'\staccato\downbow | % 55
  a8( c'^1 ees' ges' a' c'') | % 56
  <bes_2 d'^0>4\trill\mf~ \tuplet 3/2 4 { d'8 bes( c' d' ees' f') } | % 57
  <aes! f'>4~ \tuplet 3/2 4 { f'8_\markup \italic "cresc." d'( ees' f' g'^1 aes') } | % 58
  <f d' aes'>4~ \plainTriplets \tuplet 3/2 4 { aes'8 f'^4( g' aes' bes' c'') } | % 59
  <d' c''>4\f bes'8( aes' g'^3_\fing "(2)" f') | % 60
  g'8 ees' aes_\fing "(1)" f' bes^1 d' | % 61
  ees'4\>( ees16\!) bes\f( c' d' ees' d' ees' f') | % 62
  \numberedTriplets \tuplet 3/2 4 { g'8\tenuto\downbow ees'^1( f' g' aes' bes') bes'( c'' d'') } | % 63
  ees''8\upbow g'\downbow \voiceOne f'4.^\trillParen\upbow( ees'8) | % 64
  \oneVoice \barLength 5/8 <ees bes ees'>2 r8 \bar ":|." % 65
}

"viola-43-lower" = \absolute {
  \key ees \major \numericTimeSignature \time 3/4 \partial 8
  \voiceTwo
  s8 | % 0
  s2. | % 1
  s2. | % 2
  s2. | % 3
  s2. | % 4
  s2. | % 5
  s2. | % 6
  s2. | % 7
  s2. | % 8
  s2. | % 9
  s2. | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  s2. | % 15
  s2. | % 16
  s2. | % 17
  s2. | % 18
  s2. | % 19
  s2. | % 20
  s2. | % 21
  s2. | % 22
  s2. | % 23
  s2. | % 24
  s4 f4. r8 | % 25
  \barLength 5/8 s2 s8 | % 26
  \partial 8 s8 | % 27
  \barLength 3/4 s2. | % 28
  s2. | % 29
  s2. | % 30
  s2. | % 31
  s2. | % 32
  s2. | % 33
  s2. | % 34
  s2. | % 35
  s2. | % 36
  s2. | % 37
  s2. | % 38
  s2. | % 39
  s2. | % 40
  s2. | % 41
  s2. | % 42
  s2. | % 43
  s2. | % 44
  s2. | % 45
  s2. | % 46
  s2. | % 47
  s2. | % 48
  s2. | % 49
  s2. | % 50
  s2. | % 51
  s2. | % 52
  s2. | % 53
  s2. | % 54
  s2. | % 55
  s2. | % 56
  s2. | % 57
  s2. | % 58
  s2. | % 59
  s2. | % 60
  s2. | % 61
  s2. | % 62
  s2. | % 63
  s4 bes4. r8 | % 64
  \barLength 5/8 s2 s8 \bar ":|." % 65
}
