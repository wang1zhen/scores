\version "2.24.4"

"viola-216" = \absolute {
  \clef alto \key c \major \time 3/4
  \tempo "Andante"
  \partial 4 c''8(\p\upbow g') | % 1
  \voiceOne e'4.\downbow e'\upbow | % 2
  \oneVoice <c' e'>4( <b d'>) g'8( f') | % 3
  \voiceOne d'4.^0 d' | % 4
  \oneVoice <b d'>4( <c' e'>) c'8( e') | % 5
  \voiceOne g'4. g' | % 6
  \oneVoice <cis'_4 g'>4(\tenuto <d' f'>)\tenuto g8( b) | % 7
  <d' f'>4 <d' b'> \voiceOne a'8( g') | % 8
  \oneVoice <d' f'>4 <c' e'> e''8( c'') | % 9
  \voiceOne g'4. g' | % 10
  \oneVoice <cis'_4 g'>4( <d' f'>) b8( d') | % 11
  <d' b'>4( <b a'>) <b g'>8( <d' f'>) | % 12
  <g f'>4( <c' e'>) e'8( g') | % 13
  \voiceOne c''4. c'' | % 14
  \oneVoice <f'! e''>4( <f' d''>) <e' c''>8( g') | % 15
  e'4 g8\tenuto[ b\tenuto] e'(\tenuto[ <f d'>)\tenuto] | % 16
  <e c'>2 b8( c') | % 17
  \voiceOne bes'4. bes' | % 18
  \oneVoice <d' bes'>4(\tenuto <f' a'>)\tenuto gis'8( a')^0 | % 19
  \voiceOne ees''4. ees'' | % 20
  \oneVoice <g' ees''>4(\tenuto <f' d''>)\tenuto cis''8( d'') | % 21
  \voiceOne f''4.^4 f'' | % 22
  \oneVoice <g' ees''>4( <ees'_4 g'^3>)\tenuto d''8( c'') | % 23
  \voiceOne bes'2 c''8( cis'') | % 24
  \oneVoice <f' d''>2 d'8( f') | % 25
  \voiceOne d''4. d'' | % 26
  \oneVoice <d' bes'>4(\tenuto <ees' a'>)\tenuto c'8( ees') | % 27
  \voiceOne ees''4. ees'' | % 28
  \oneVoice <g' ees''>4 <f'! d''> cis''8\tenuto d''\tenuto | % 29
  <d' f''>4. bes'8( a'_0 aes')_4 | % 30
  <g'_3 ees''>4(\tenuto <ees'_4 g'^3>)\tenuto d''8( c'') | % 31
  <d' bes'>4 <ees' a'>(\tenuto <ees' c''>)\tenuto | % 32
  <d' bes'>2 f8(_"broad" e!) | % 33
  \voiceOne r4 r8 c'( d' c') | % 34
  \oneVoice <d bes>4( f) f8( e!) | % 35
  \voiceOne r4 r8 d'(^4\> a c')\! | % 36
  \oneVoice <d bes>2 <g_4 b!^3>4\mf | % 37
  <d_1 b_3 f'^2>4.\f fis'8(^2 g'^3 gis'^4) | % 38
  <d' b'>4. a'8(\tenuto g'\tenuto_\markup \italic "rit." fis')\tenuto | % 39
  \voiceOne f'!2^2 \oneVoice <b_2 g'^3>4 | % 40
  \voiceOne e'4.\p^\markup \italic "a tempo" e' | % 41
  \oneVoice <e'_4 g'^3>2 <c' e'>4 | % 42
  \voiceOne f'4. f' | % 43
  \oneVoice <d' f'>2 <f' b'>4 | % 44
  \voiceOne d''4. d'' | % 45
  \oneVoice <d' f''>2 <d' b'>4 | % 46
  \voiceOne e''4. e'' | % 47
  \oneVoice <e' c''>2 <g g'>4 | % 48
  \voiceOne e''4. e'' | % 49
  \oneVoice <e' e''>2 <e' c''>4 | % 50
  \voiceOne g'4. g' | % 51
  \oneVoice <cis' a'>2 <a g'>4 | % 52
  \voiceOne f'4. f' | % 53
  f'4 f'2 | % 54
  e'4 e'2 | % 55
  \oneVoice <g e'>4 <f b>(\tenuto <f d'>)\tenuto | % 56
  \partial 2 <e c'>2 \bar "|." % 57
}

"viola-216-lower" = \absolute {
  \key c \major \time 3/4
  \voiceTwo
  \partial 4 s4 | % 1
  r4 r8 g( b c') | % 2
  s2. | % 3
  r4 r8 g( b d')_4 | % 4
  s2. | % 5
  r4 r8 c'( b c') | % 6
  s2. | % 7
  s2 b4 | % 8
  s2. | % 9
  r4 r8 g( b c') | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  r4 r8 g'(_3 fis'_3 g')_3 | % 14
  s2. | % 15
  s2. | % 16
  s2. | % 17
  r4 r8 g'( f'_2 e')_2 | % 18
  s2. | % 19
  r4 r8 g'( fis'_2 f'!)_2 | % 20
  s2. | % 21
  r4 r8 d'( f' e') | % 22
  s2. | % 23
  d'4( f') ees' | % 24
  s2. | % 25
  r4 r8 bes'(_4 a'_4 g')_3 | % 26
  s2. | % 27
  r4 r8 g'( fis' g') | % 28
  s2. | % 29
  s2. | % 30
  s2. | % 31
  s2. | % 32
  s2. | % 33
  ees4. ees | % 34
  s2. | % 35
  ees4. ees | % 36
  s2. | % 37
  s2. | % 38
  s2. | % 39
  b4(_3 g) s4 | % 40
  r4 r8 g( b c') | % 41
  s2. | % 42
  r4 r8 g( b_3 c')_3 | % 43
  s2. | % 44
  r4 r8 f'( e' f') | % 45
  s2. | % 46
  r4 r8 g'( fis' g') | % 47
  s2. | % 48
  r4 r8 g'( fis' g') | % 49
  s2. | % 50
  r4 r8 c'( b c') | % 51
  s2. | % 52
  r4 r8 a(_1 gis_1 a)_1 | % 53
  d'4 a( aes) | % 54
  g!4 b(\tenuto c')\tenuto | % 55
  s2. | % 56
  \partial 2 s2 \bar "|." % 57
}
