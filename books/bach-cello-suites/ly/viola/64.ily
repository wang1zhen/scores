\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 44 页

"viola-64" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 3/2
  \voiceOne
  \voiceOne b'2 b'2.( c''4^\fing "(1)") | % 1
  a'4^\fing "(3)"( fis') g'2.^3( e''4) | % 2
  d''4( b') c''2.( d''4) | % 3
  c''4( b') c''\tenuto a'\tenuto b'2 | % 4
  b'2 cis''2.( d''4) | % 5
  e''4( fis') g'2.( a'4) | % 6
  g'4( fis') fis'( e') e'( g')\upbow | % 7
  g'4( fis') fis'1 \bar ":|.|:" % 8
  a'2 a'2.( a'4\tenuto) | % 9
  a'4( fis') \oneVoice gis'^1 d'8(_\markup \italic "cresc." e') f'!4^\tenuto( \stemUp a^2_\tenuto) | % 10
  \stemNeutral <gis^1 f'^3 b'^2>4( d'^0) e'^1 b'8( c'') d''4^\tenuto( \stemUp gis^1_\tenuto) | % 11
  \voiceOne d''4( b'\>) c''2.( c''4\staccato\p) | % 12
  c''4( b') f''2^4( \stemDown a'4\tenuto)( c'\tenuto) | % 13
  \oneVoice \stemUp b4^1\>( \stemNeutral a'^3) g' f'' <c' g' e''>2\! | % 14
  \voiceOne g'4^2( a') a'^2( b') b'^2^1( c'') | % 15
  c''2 c''2. e''4\upbow^2 | % 16
  \oneVoice <c' g' e''>4( <e' c''>^4) <e' c''>( a') a'( fis'!^1) | % 17
  fis'4( d') d'( c') c'( d''\flageolet) | % 18
  <b_2 g' d''^3>4( <d' b'>) <d' b'>( g') g'( e') | % 19
  e'4\<( c') c'^2( \stemUp b) b( \stemNeutral c''^4)\! | % 20
  \stemDown <a^1 fis'^3 c''^2>4\mp( <b g'>^2^3) <b g'>(_\markup \italic "cresc." <a fis'>) <a fis'>( <g e'>) | % 21
  <g e' c''>4( <a fis'>^1^3) <a fis'>( <g e'>^0^1) <g e'>( \stemUp <fis a d'>) | % 22
  \voiceOne <fis a d'>4_\tenuto\downbow c''\tenuto c''( b') b'\upbow( cis'') | % 23
  cis''4( d''\upbow) d''2. fis'4 | % 24
  <d b g' d''>4\f( <d' b'>) <d' b'>( <b g'>) <b g'>\downbow( <a fis'>\upbow) | % 25
  <d b g' d''>4 c' fis'2.( g'4^3) | % 26
  \oneVoice \stemDown <d bes g' d''>4( <d' bes'>) <d' bes'>( <bes g'>) <bes g'>\downbow( <a fis'>\upbow) | % 27
  \stemUp <d a fis'>4 \stemNeutral g'8( a') \stemUp <dis b! fis' a'>2._\markup \italic "cresc." \stemNeutral g'4 | % 28
  <e b g'>4 a'8( b'16 c'') c''4( b') \stemDown <g f' b'>\upbow( a') | % 29
  \stemUp <c c' e' a'>4_\tenuto\f( \stemDown <d' b'>) <d' b'>( <c' a'>) <c' a'>\downbow <b g'>\upbow | % 30
  \voiceOne g'2 g' fis' | % 31
  fis'4( g') g'1 \bar ":|." % 32
}

"viola-64-lower" = \absolute {
  \key g \major \numericTimeSignature \time 3/2
  \voiceTwo
  \voiceTwo <g d'>2\p d'2. s4 | % 1
  <c c'>2 b2._2 s4 | % 2
  <d b g'>2 <a fis'> s | % 3
  <g d'>2\> s4 s4 s2\! | % 4
  <e g e'>2\mp g' s | % 5
  <cis a g'>4 s a2. s4 | % 6
  <d a>2 g a | % 7
  <d a>2 s4\> s s s\! | % 8
  <d a fis'>2\mp <c a fis'>2. s4 | % 9
  <b d'>4 s s1 | % 10
  s1. | % 11
  <a e'>2\mf e'2. s4 | % 12
  d'2~ d'4^( g') s2 | % 13
  s1. | % 14
  <e c'>2\mf_1 <f c'>_1 <g f'>_0 | % 15
  <c g>2 e'2. s4 | % 16
  s1. | % 17
  s1. | % 18
  s1. | % 19
  s1. | % 20
  s1. | % 21
  s1. | % 22
  s2 <g d'>2 <e g e'>4 s | % 23
  <d a fis'>4 s fis'2. c'!4 | % 24
  s1. | % 25
  s2 c'4\mf_( a) a^\upbow_( bes)_2 | % 26
  s1. | % 27
  s1. | % 28
  s1. | % 29
  s1. | % 30
  c2 d s | % 31
  <g b>2_4 b1 \bar ":|." % 32
}

"viola-64-middle" = \absolute {
  \key g \major \numericTimeSignature \time 3/2
  \voiceThree
  s1. | % 1
  s1. | % 2
  s1. | % 3
  s1. | % 4
  s1. | % 5
  s1. | % 6
  s1. | % 7
  s1. | % 8
  s1. | % 9
  s1. | % 10
  s1. | % 11
  s1. | % 12
  s1. | % 13
  s1. | % 14
  s1. | % 15
  \voiceFour f'4( d'\>) s2. s4\p | % 16
  s1. | % 17
  s1. | % 18
  s1. | % 19
  s1. | % 20
  s1. | % 21
  s1. | % 22
  s1. | % 23
  s1. | % 24
  s1. | % 25
  s1. | % 26
  s1. | % 27
  s1. | % 28
  s1. | % 29
  s1. | % 30
  \voiceFour b4^( a) a^( c') c'^( b) | % 31
  s1. \bar ":|." % 32
}
