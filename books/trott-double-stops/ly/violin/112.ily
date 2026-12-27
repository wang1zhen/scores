\version "2.24.4"

"violin-112" = \absolute {
  \clef treble \key c \major \time 4/4
  \tempo "Commodo"
  <c'' e''>8\staccato\p e'\staccato e'\staccato <c'' e''>\staccato <b' e''>\staccato e'\staccato e'\staccato <b' e''>\staccato | % 1
  <a' e''>8\staccato gis'\staccato a'\staccato <b' e''>\staccato <c'' e''>\staccato e'\staccato e'\staccato <c'' e''>\staccato | % 2
  <b' e''>8 e''^0 e'' <b' e''> <c'' e''> e'' e'' <c'' a''> | % 3
  <b' g''>8 d'' e'' <b'_2 f''> <c''_2 e''> e' e' <d'' e''> | % 4
  <c'' e''>8 e' e' <c'' e''> <b' e''> e' e' <b' e''> | % 5
  <a' e''>8 d'' c'' <b' e''> <a' e''> e' e' <e' a'> | % 6
  <f' a'>8 d'' d'' <f' a'> <e' a'> c'' c'' <e' a'> | % 7
  <d' b'>8 e' c'' <gis' b'> <e' a'> a a <f' a'> | % 8
  <e' a'>8 a a <e' a'> <d' a'> a a <d' a'> | % 9
  <e' a'>8 g' f' <e' a'> <d' a'> a a <d' a'> | % 10
  \hold "1" <e' a'>8\startTextSpan c'' c'' <e' a'> <d' b'>\stopTextSpan d'' d'' <d' b'> | % 11
  <e' c''>8 e' c'' <d' b'> <c' a'> a a <f' a'> | % 12
  <e' a'>8 a a <e' a'> <d' a'> a a <d' a'> | % 13
  <e' a'>8 g' f' <e' a'> <d' a'> a a <d' a'> | % 14
  <e' a'>8 c'' c'' <e' a'> <d' b'> d'' f'' <d' b'> | % 15
  <e' c''>8 e' c'' <d' b'> <a e' a'> b' c'' d'' | % 16
  \voiceOne e''8^4 \oneVoice e' a' \voiceOne e'' \oneVoice <a' f''> f' a' <a' f''> | % 17
  <d'' b''>8 b' d'' <d'' b''> <c'' a''> a' c'' <c'' a''> | % 18
  <b' g''>8 g' b' <b' g''> <a' f''> d' f' <a' f''> | % 19
  <c'' e''>8[ e' c'' <d' b'>] \voiceOne a'^4[ b' c'' d''] | % 20
  e''8 \oneVoice e' a' \voiceOne e'' \oneVoice <a' f''> f' a' <a' f''> | % 21
  <d'' b''>8 d'' c'' <b' e''> <a' e''> e' a'_4 <e' a'> | % 22
  <f' a'>8 d'' f'' <d' b'> <e' a'> c'' e'' <b' gis''> | % 23
  <c'' a''>8 e'' c''' <b' e''> <a' e''> b' c'' d'' | % 24
  <c'' e''>8 e' e' <c'' e''> <b' e''> e' e' <b' e''> | % 25
  <a' e''>8 gis' a' <b' e''> <c'' e''> e' e' <c'' e''> | % 26
  <b' e''>8 e'' e'' <b' e''> <c'' e''> e'' e'' <c'' a''> | % 27
  <b' g''>8 d'' e'' <b'_2 f''> <c'' e''> e' e' <d'' e''> | % 28
  <c'' e''>8 e' e' <c'' e''> <b' e''> e' e' <b' e''> | % 29
  <a' e''>8 gis' a' <b' e''> <c'' e''> e' e' <c'' e''> | % 30
  <b' e''>8 g'' g'' <b' e''> <a' fis''> a'' a'' <a' fis''> | % 31
  <b' g''>8 b' dis'' <a' fis''> <b' e''> e' e' <c'' e''> | % 32
  <b' e''>8 e' e' <b' e''> <a' e''> e' e' <a' e''> | % 33
  <b' e''>8 d'' c'' <b' e''> <a' e''> e' e' <a' e''> | % 34
  <b' e''>8 e' e' e' <a' e''> e' e'_\markup \italic "rit." e' | % 35
  <b' e''>8 d'' c'' <b' e''> <a' e''>4 a\fermata \bar "|." % 36
}

"violin-112-lower" = \absolute {
  \key c \major \time 4/4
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
  e''8_0 s4 e''8 s2 | % 17
  s1 | % 18
  s1 | % 19
  s2 a'8_0 s4. | % 20
  e''8 s4 e''8 s2 | % 21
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
