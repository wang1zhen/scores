\version "2.24.4"
\include "ly/shared/exercise.ily"

% A Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key a \minor a,4^1 b, c d^0 e^1 f gis^1 a \bar "|"
    b c'^1_1 d'^2_3 e'^4_1 \clef treble f'^1_2 gis'^2_1 a'^3 b'^1_1 \bar "|"
    c'' d''^1 e''_1 f''^1 gis''^2_1 a''^3 b''^1_1 c''' \bar "|"
    d'''^1 e'''_1 f'''^1 gis'''_1 a'''^3_2 gis''' f'''_2 e'''^2
    \break
    % line 2
    \clef treble \key a \minor d'''4_3 c'''^2 b'' a''^3_2 gis'' f''_2 e''^2 d''_3 \bar "|"
    c''^2 b' a'^3_2 gis'^2 f'^1_2 e'^4 d'^2_3 c' \clef bass \bar "|"
    b^4_4 a gis f^2 e^1 d^0 c b,
    \bar "||"
  }
}
