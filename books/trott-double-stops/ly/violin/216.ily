\version "2.24.4"

"violin-216" = \absolute {
  \clef treble \key g \major \time 3/4
  \tempo "Andante"
  \partial 4 g''8(\p\upbow d'') | % 1
  \voiceOne b'4.\downbow b'\upbow | % 2
  \oneVoice <g' b'>4( <fis' a'>) d''8( c'') | % 3
  \voiceOne a'4.^0 a' | % 4
  \oneVoice <fis' a'>4( <g' b'>) g'8( b') | % 5
  \voiceOne d''4. d'' | % 6
  \oneVoice <gis'_4 d''>4(\tenuto <a' c''>)\tenuto d'8( fis') | % 7
  <a' c''>4 <a' fis''> \voiceOne e''8( d'') | % 8
  \oneVoice <a' c''>4 <g' b'> b''8( g'') | % 9
  \voiceOne d''4. d'' | % 10
  \oneVoice <gis'_4 d''>4( <a' c''>) fis'8( a') | % 11
  <a' fis''>4( <fis' e''>) <fis' d''>8( <a' c''>) | % 12
  <d' c''>4( <g' b'>) b'8( d'') | % 13
  \voiceOne g''4. g'' | % 14
  \oneVoice <c''! b''>4( <c'' a''>) <b' g''>8( d'') | % 15
  b'4 d'8\tenuto[ fis'\tenuto] b'(\tenuto[ <c' a'>)\tenuto] | % 16
  <b g'>2 fis'8( g') | % 17
  \voiceOne f''4. f'' | % 18
  \oneVoice <a' f''>4(\tenuto <c'' e''>)\tenuto dis''8( e'')^0 | % 19
  \voiceOne bes''4. bes'' | % 20
  \oneVoice <d'' bes''>4(\tenuto <c'' a''>)\tenuto gis''8( a'') | % 21
  \voiceOne c'''4.^4 c''' | % 22
  \oneVoice <d'' bes''>4( <bes'_4 d''^3>)\tenuto a''8( g'') | % 23
  \voiceOne f''2 g''8( gis'') | % 24
  \oneVoice <c'' a''>2 a'8( c'') | % 25
  \voiceOne a''4. a'' | % 26
  \oneVoice <a' f''>4(\tenuto <bes' e''>)\tenuto g'8( bes') | % 27
  \voiceOne bes''4. bes'' | % 28
  \oneVoice <d'' bes''>4 <c''! a''> gis''8\tenuto a''\tenuto | % 29
  <a' c'''>4. f''8( e''_0 ees'')_4 | % 30
  <d''_3 bes''>4(\tenuto <bes'_4 d''^3>)\tenuto a''8( g'') | % 31
  <a' f''>4 <bes' e''>(\tenuto <bes' g''>)\tenuto | % 32
  <a' f''>2 c'8(_"broad" b!) | % 33
  \voiceOne r4 r8 g'( a' g') | % 34
  \oneVoice <a f'>4( c') c'8( b!) | % 35
  \voiceOne r4 r8 a'(^4\> e' g')\! | % 36
  \oneVoice <a f'>2 <d'_4 fis'!^3>4\mf | % 37
  <a_1 fis'_3 c''^2>4.\f cis''8(^2 d''^3 dis''^4) | % 38
  <a' fis''>4. e''8(\tenuto d''\tenuto_\markup \italic "rit." cis'')\tenuto | % 39
  \voiceOne c''!2^2 \oneVoice <fis'_2 d''^3>4 | % 40
  \voiceOne b'4.\p^\markup \italic "a tempo" b' | % 41
  \oneVoice <b'_4 d''^3>2 <g' b'>4 | % 42
  \voiceOne c''4. c'' | % 43
  \oneVoice <a' c''>2 <c'' fis''>4 | % 44
  \voiceOne a''4. a'' | % 45
  \oneVoice <a' c'''>2 <a' fis''>4 | % 46
  \voiceOne b''4. b'' | % 47
  \oneVoice <b' g''>2 <d' d''>4 | % 48
  \voiceOne b''4. b'' | % 49
  \oneVoice <b' b''>2 <b' g''>4 | % 50
  \voiceOne d''4. d'' | % 51
  \oneVoice <gis' e''>2 <e' d''>4 | % 52
  \voiceOne c''4. c'' | % 53
  c''4 c''2 | % 54
  b'4 b'2 | % 55
  \oneVoice <d' b'>4 <c' fis'>(\tenuto <c' a'>)\tenuto | % 56
  \partial 2 <b g'>2 \bar "|." % 57
}

"violin-216-lower" = \absolute {
  \key g \major \time 3/4
  \voiceTwo
  \partial 4 s4 | % 1
  r4 r8 d'( fis' g') | % 2
  s2. | % 3
  r4 r8 d'( fis' a')_4 | % 4
  s2. | % 5
  r4 r8 g'( fis' g') | % 6
  s2. | % 7
  s2 fis'4 | % 8
  s2. | % 9
  r4 r8 d'( fis' g') | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  r4 r8 d''(_3 cis''_3 d'')_3 | % 14
  s2. | % 15
  s2. | % 16
  s2. | % 17
  r4 r8 d''( c''_2 b')_2 | % 18
  s2. | % 19
  r4 r8 d''( cis''_2 c''!)_2 | % 20
  s2. | % 21
  r4 r8 a'( c'' b') | % 22
  s2. | % 23
  a'4( c'') bes' | % 24
  s2. | % 25
  r4 r8 f''(_4 e''_4 d'')_3 | % 26
  s2. | % 27
  r4 r8 d''( cis'' d'') | % 28
  s2. | % 29
  s2. | % 30
  s2. | % 31
  s2. | % 32
  s2. | % 33
  bes4. bes | % 34
  s2. | % 35
  bes4. bes | % 36
  s2. | % 37
  s2. | % 38
  s2. | % 39
  fis'4(_3 d') s4 | % 40
  r4 r8 d'( fis' g') | % 41
  s2. | % 42
  r4 r8 d'( fis'_3 g')_3 | % 43
  s2. | % 44
  r4 r8 c''( b' c'') | % 45
  s2. | % 46
  r4 r8 d''( cis'' d'') | % 47
  s2. | % 48
  r4 r8 d''( cis'' d'') | % 49
  s2. | % 50
  r4 r8 g'( fis' g') | % 51
  s2. | % 52
  r4 r8 e'(_1 dis'_1 e')_1 | % 53
  a'4 e'( ees') | % 54
  d'!4 fis'(\tenuto g')\tenuto | % 55
  s2. | % 56
  \partial 2 s2 \bar "|." % 57
}
