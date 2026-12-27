\version "2.24.4"

"viola-112" = \absolute {
  \clef alto \key f \major \time 4/4
  \tempo "Commodo"
  <f' a'>8\staccato\p a\staccato a\staccato <f' a'>\staccato <e' a'>\staccato a\staccato a\staccato <e' a'>\staccato | % 1
  <d' a'>8\staccato cis'\staccato d'\staccato <e' a'>\staccato <f' a'>\staccato a\staccato a\staccato <f' a'>\staccato | % 2
  <e' a'>8 a'^0 a' <e' a'> <f' a'> a' a' <f' d''> | % 3
  <e' c''>8 g' a' <e'_2 bes'> <f'_2 a'> a a <g' a'> | % 4
  <f' a'>8 a a <f' a'> <e' a'> a a <e' a'> | % 5
  <d' a'>8 g' f' <e' a'> <d' a'> a a <a d'> | % 6
  <bes d'>8 g' g' <bes d'> <a d'> f' f' <a d'> | % 7
  <g e'>8 a f' <cis' e'> <a d'> d d <bes d'> | % 8
  <a d'>8 d d <a d'> <g d'> d d <g d'> | % 9
  <a d'>8 c' bes <a d'> <g d'> d d <g d'> | % 10
  \hold "1" <a d'>8\startTextSpan f' f' <a d'> <g e'>\stopTextSpan g' g' <g e'> | % 11
  <a f'>8 a f' <g e'> <f d'> d d <bes d'> | % 12
  <a d'>8 d d <a d'> <g d'> d d <g d'> | % 13
  <a d'>8 c' bes <a d'> <g d'> d d <g d'> | % 14
  <a d'>8 f' f' <a d'> <g e'> g' bes' <g e'> | % 15
  <a f'>8 a f' <g e'> <d a d'> e' f' g' | % 16
  \voiceOne a'8^4 \oneVoice a d' \voiceOne a' \oneVoice <d' bes'> bes d' <d' bes'> | % 17
  <g' e''>8 e' g' <g' e''> <f' d''> d' f' <f' d''> | % 18
  <e' c''>8 c' e' <e' c''> <d' bes'> g bes <d' bes'> | % 19
  <f' a'>8[ a f' <g e'>] \voiceOne d'^4[ e' f' g'] | % 20
  a'8 \oneVoice a d' \voiceOne a' \oneVoice <d' bes'> bes d' <d' bes'> | % 21
  <g' e''>8 g' f' <e' a'> <d' a'> a d'_4 <a d'> | % 22
  <bes d'>8 g' bes' <g e'> <a d'> f' a' <e' cis''> | % 23
  <f' d''>8 a' f'' <e' a'> <d' a'> e' f' g' | % 24
  <f' a'>8 a a <f' a'> <e' a'> a a <e' a'> | % 25
  <d' a'>8 cis' d' <e' a'> <f' a'> a a <f' a'> | % 26
  <e' a'>8 a' a' <e' a'> <f' a'> a' a' <f' d''> | % 27
  <e' c''>8 g' a' <e'_2 bes'> <f' a'> a a <g' a'> | % 28
  <f' a'>8 a a <f' a'> <e' a'> a a <e' a'> | % 29
  <d' a'>8 cis' d' <e' a'> <f' a'> a a <f' a'> | % 30
  <e' a'>8 c'' c'' <e' a'> <d' b'> d'' d'' <d' b'> | % 31
  <e' c''>8 e' gis' <d' b'> <e' a'> a a <f' a'> | % 32
  <e' a'>8 a a <e' a'> <d' a'> a a <d' a'> | % 33
  <e' a'>8 g' f' <e' a'> <d' a'> a a <d' a'> | % 34
  <e' a'>8 a a a <d' a'> a a_\markup \italic "rit." a | % 35
  <e' a'>8 g' f' <e' a'> <d' a'>4 d\fermata \bar "|." % 36
}

"viola-112-lower" = \absolute {
  \key f \major \time 4/4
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
  s1 | % 14
  s1 | % 15
  s1 | % 16
  a'8_0 s4 a'8 s2 | % 17
  s1 | % 18
  s1 | % 19
  s2 d'8_0 s4. | % 20
  a'8 s4 a'8 s2 | % 21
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
  s1 \bar "|." % 36
}
