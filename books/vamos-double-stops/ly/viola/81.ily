\version "2.24.4"

% Index of the basic patterns, first position
% Written by generate.py; edit the rules there.

"viola-81" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \mark \markup \small \bold "I · G and D" f'2^2 a'^4 | % 1
  \mark \markup \small \bold "C and G" b2^2 d'^4 | % 2
  \mark \markup \small \bold "D and A" c''2^2 e''^4 \bar "||" \break % 3
  \mark \markup \small \bold "II · G and D" g'2^3 a'^4 | % 4
  \mark \markup \small \bold "C and G" c'2^3 d'^4 | % 5
  \mark \markup \small \bold "D and A" d''2^3 e''^4 \bar "||" \break % 6
  \mark \markup \small \bold "III · G and D" e'2^1 a'^4 | % 7
  \mark \markup \small \bold "C and G" a2^1 d'^4 | % 8
  \mark \markup \small \bold "D and A" b'2^1 e''^4 \bar "||" \break % 9
  \mark \markup \small \bold "IV · G and D" e'2^1 f'^2 | % 10
  \mark \markup \small \bold "C and G" a2^1 b^2 | % 11
  \mark \markup \small \bold "D and A" b'2^1 c''^2 \bar "||" \break % 12
  \mark \markup \small \bold "V · G and D" f'2^2 g'^3 | % 13
  \mark \markup \small \bold "C and G" b2^2 c'^3 | % 14
  \mark \markup \small \bold "D and A" c''2^2 d''^3 \bar "||" \break % 15
  \mark \markup \small \bold "VI · G and D" e'2^1 g'^3 | % 16
  \mark \markup \small \bold "C and G" a2^1 c'^3 | % 17
  \mark \markup \small \bold "D and A" b'2^1 d''^3 \bar "||" \break % 18
  \mark \markup \small \bold "VII · G and D" a'2^3 b'^4 | % 19
  \mark \markup \small \bold "C and G" d'2^3 e'^4 | % 20
  \mark \markup \small \bold "D and A" e''2^3 f''^4 \bar "|." % 21
}

"viola-81-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  a2_1 c'_3 | % 1
  d2_1 f_3 | % 2
  e'2_1 g'_3 \bar "||" \break % 3
  a2_1 b_2 | % 4
  d2_1 e_2 | % 5
  e'2_1 f'_2 \bar "||" \break % 6
  b2_2 c'_3 | % 7
  e2_2 f_3 | % 8
  f'2_2 g'_3 \bar "||" \break % 9
  c'2_3 d'_4 | % 10
  f2_3 g_4 | % 11
  g'2_3 a'_4 \bar "||" \break % 12
  a2_1 d'_4 | % 13
  d2_1 g_4 | % 14
  e'2_1 a'_4 \bar "||" \break % 15
  b2_2 d'_4 | % 16
  e2_2 g_4 | % 17
  f'2_2 a'_4 \bar "||" \break % 18
  a2_1 b_2 | % 19
  d2_1 e_2 | % 20
  e'2_1 f'_2 \bar "|." % 21
}
