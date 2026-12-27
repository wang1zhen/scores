\version "2.24.4"

% Index of the basic patterns, first position
% Written by generate.py; edit the rules there.

"violin-81" = \absolute {
  \clef treble \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \mark \markup \small \bold "I · D and A" c''2^2 e''^4 | % 1
  \mark \markup \small \bold "G and D" f'2^2 a'^4 | % 2
  \mark \markup \small \bold "A and E" g''2^2 b''^4 \bar "||" \break % 3
  \mark \markup \small \bold "II · D and A" d''2^3 e''^4 | % 4
  \mark \markup \small \bold "G and D" g'2^3 a'^4 | % 5
  \mark \markup \small \bold "A and E" a''2^3 b''^4 \bar "||" \break % 6
  \mark \markup \small \bold "III · D and A" b'2^1 e''^4 | % 7
  \mark \markup \small \bold "G and D" e'2^1 a'^4 | % 8
  \mark \markup \small \bold "A and E" f''2^1 b''^4 \bar "||" \break % 9
  \mark \markup \small \bold "IV · D and A" b'2^1 c''^2 | % 10
  \mark \markup \small \bold "G and D" e'2^1 f'^2 | % 11
  \mark \markup \small \bold "A and E" f''2^1 g''^2 \bar "||" \break % 12
  \mark \markup \small \bold "V · D and A" c''2^2 d''^3 | % 13
  \mark \markup \small \bold "G and D" f'2^2 g'^3 | % 14
  \mark \markup \small \bold "A and E" g''2^2 a''^3 \bar "||" \break % 15
  \mark \markup \small \bold "VI · D and A" b'2^1 d''^3 | % 16
  \mark \markup \small \bold "G and D" e'2^1 g'^3 | % 17
  \mark \markup \small \bold "A and E" f''2^1 a''^3 \bar "||" \break % 18
  \mark \markup \small \bold "VII · D and A" e''2^3 f''^4 | % 19
  \mark \markup \small \bold "G and D" a'2^3 b'^4 | % 20
  \mark \markup \small \bold "A and E" b''2^3 c'''^4 \bar "|." % 21
}

"violin-81-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  e'2_1 g'_3 | % 1
  a2_1 c'_3 | % 2
  b'2_1 d''_3 \bar "||" \break % 3
  e'2_1 f'_2 | % 4
  a2_1 b_2 | % 5
  b'2_1 c''_2 \bar "||" \break % 6
  f'2_2 g'_3 | % 7
  b2_2 c'_3 | % 8
  c''2_2 d''_3 \bar "||" \break % 9
  g'2_3 a'_4 | % 10
  c'2_3 d'_4 | % 11
  d''2_3 e''_4 \bar "||" \break % 12
  e'2_1 a'_4 | % 13
  a2_1 d'_4 | % 14
  b'2_1 e''_4 \bar "||" \break % 15
  f'2_2 a'_4 | % 16
  b2_2 d'_4 | % 17
  c''2_2 e''_4 \bar "||" \break % 18
  e'2_1 f'_2 | % 19
  a2_1 b_2 | % 20
  b'2_1 c''_2 \bar "|." % 21
}
