\version "2.24.4"

"violin-130" = \absolute {
  \clef treble \key g \major \time 4/4
  \tempo "Allegro risoluto"
  \partial 4 d'4\upbow\f | % 1
  <g d' b'>4\downbow \tuplet 3/2 4 { b'8^(_\=1(\staccato^\upbow a'\staccato g')\staccato } d'4\=1)\staccato^\downbow <g d' b'>^\upbow_\downbow | % 2
  <g e' c''>4\downbow \tuplet 3/2 4 { e'8^(_\=1(\staccato^\upbow g'\staccato b')\staccato } c''4\=1)\staccato^\downbow <c' g' e''>^\upbow_\downbow | % 3
  <a fis' d''>4\downbow \tuplet 3/2 4 { fis'8^(_\=1(\staccato^\upbow e'\staccato d')\staccato } c''4\=1)\staccato^\downbow <c' fis' a'>^\upbow_\downbow | % 4
  <g d' b'>4\downbow \tuplet 3/2 4 { b'8^(_\=1(\staccato^\upbow a'\staccato g')\staccato } d''4\=1)^\downbow <g d'>^\upbow_\downbow | % 5
  \plainTriplets <g d' b'>4^\markup \italic "simile" \tuplet 3/2 4 { b'8 a' g' } d'4 <g d' b'> | % 6
  <g e' c''>4 \tuplet 3/2 4 { e'8 g' b' } c''4 <c' g' e''> | % 7
  <a fis' d''>4 \tuplet 3/2 4 { fis''8 e'' d'' } a'4 <d'_4 fis'_2 c''^1> | % 8
  <g g' b'>4 \tuplet 3/2 4 { e''8 d'' cis'' } d''4 <g d'> | % 9
  <g d' b'>4 \tuplet 3/2 4 { b'8 a' g' } d'4 <b g' d''> | % 10
  <c' g' e''>4 \tuplet 3/2 4 { e''8 c'' a' } e'4 <d' a' fis''> | % 11
  <d' b' g''>4 \tuplet 3/2 4 { g''8 b' e'' } d''4 <a fis'> | % 12
  <b g'>4 \tuplet 3/2 4 { fis'8 g' d'' } g''4 <g g'> | % 13
  <c' g' e''>4 \tuplet 3/2 4 { e''8 f''^1 fis''^1 } g''4 <c' g' e''> | % 14
  <b g' d''>4 \tuplet 3/2 4 { g''8 fis'' e'' } d''4 <b g' d''> | % 15
  <a e' c''>4 \tuplet 3/2 4 { c''8 d''^3 dis''^3 } e''4^4 <a e' c''> | % 16
  <g e' b'>4 \tuplet 3/2 4 { e''8 d'' c'' } b'4 <g e' b'> | % 17
  <c' e' a'>4 \tuplet 3/2 4 { a'8 ais'_1 b'_1 } c''4 <a! e' c''> | % 18
  <g e' b'>4 \tuplet 3/2 4 { b'8 e'' fis'' } g''4 <g e' b'> | % 19
  <a fis' d''>4 \tuplet 3/2 4 { fis''8^1 f''^1 e'' } d''4 <a g' cis''> | % 20
  <a fis' d''>4 \tuplet 3/2 4 { d''8 a' fis' } d'4 <d' d''> | % 21
  <g d' b' g''>4 \tuplet 3/2 4 { d''8 e'' fis'' } g''4 <d' g' b'> | % 22
  <d' fis' a'>4 \tuplet 3/2 4 { d''8 c''! b' } a'4 <d' a' fis''> | % 23
  <d' c'' a''>4 \tuplet 3/2 4 { c''8 b' c'' } fis''4 <d'_4 fis'_2 c''^1> | % 24
  <b g' b'>4 \tuplet 3/2 4 { g''8 b' e'' } d''4 <d' d''> | % 25
  <g d' b' g''>4 \tuplet 3/2 4 { d''8 e'' fis'' } g''4 <d' g' b'> | % 26
  <d' fis' a'>4 \tuplet 3/2 4 { d''8 c'' b' } a'4 <d' a' fis''> | % 27
  <d' c'' a''>4 \tuplet 3/2 4 { a''8 gis'' a'' } c'''4 <d' a' fis''> | % 28
  <g d' b' g''>4 \tuplet 3/2 4 { g''8 d'' b' } g'4 <g g'> | % 29
  <g e' e''>4 \tuplet 3/2 4 { dis''8^3 d''!^3 cis''^2 } c''!4^2 <e' c'' g''> | % 30
  <b g' d''>4 \tuplet 3/2 4 { b'8 c'' cis'' } d''4 <d' b' g''> | % 31
  <a fis'_3 c''!^2>4 \tuplet 3/2 4 { a'8 ais'_1 b'_1 } c''4 <c' fis' e''> | % 32
  <b g' d''>4 \tuplet 3/2 4 { g''8 fis'' e'' } d''4 <g g'> | % 33
  <g e' e''>4 \tuplet 3/2 4 { c''8 d''^3 dis''^3 } e''4^4 <e' c'' g''> | % 34
  <b g' d''>4 \tuplet 3/2 4 { b'8 c'' cis'' } d''4 <d' b' g''> | % 35
  <a g' c''!>4 \tuplet 3/2 4 { a'8 ais' b' } c''4 <c' fis' e''> | % 36
  <b g' d''>4 \tuplet 3/2 4 { g''8 d'' c'' } b'4 <g g'> | % 37
  <g e' e''>4 \tuplet 3/2 4 { e''8 f'' fis'' } g''4 <fis'_3 c'' e''> | % 38
  <b g' d''>4 \tuplet 3/2 4 { b'8 c'' cis'' } d''4 <g d' b'> | % 39
  <a fis'_3 c''!^2>4 \tuplet 3/2 4 { e'8_1 dis'_1 e'_1 } fis'4 <d'! fis' b'> | % 40
  <g d' b' g''>4 \tuplet 3/2 4 { d'8_4 cis' d' } <c'!\harmonic_3>4\fermata^"harm." d'\upbow | % 41
  <g d' b'>4 \tuplet 3/2 4 { b'8 a' g' } d'4 <g d' b'> | % 42
  <g e' c''>4 \tuplet 3/2 4 { e'8 g' b' } c''4 <c' g' e''> | % 43
  <a fis' d''>4 \tuplet 3/2 4 { fis'8 e' d' } c''4 <c' fis' a'> | % 44
  <g d' b'>4 \tuplet 3/2 4 { b'8 a' g' } d''4 <g d'> | % 45
  <g d' b'>4 \tuplet 3/2 4 { b'8 a' g' } d'4 <g d' b'> | % 46
  <g e' c''>4 \tuplet 3/2 4 { e'8 g' b' } c''4 <c' g' e''> | % 47
  <a fis' d''>4 \tuplet 3/2 4 { d''8 c'' e' } fis'4 <c' d' b'> | % 48
  <b g'>4\downbow \tuplet 3/2 4 { fis'8(\upbow\staccato g'\staccato d'')\staccato } <g d' b' g''>4\downbow r\fermata \bar "|." % 49
}
