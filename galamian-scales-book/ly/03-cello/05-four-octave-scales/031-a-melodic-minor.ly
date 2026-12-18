\version "2.24.4"
\include "ly/shared/exercise.ily"

% A Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key a \minor a,4^1 b, c d^0 e^1 fis gis a^0 \bar "|"
    b^1 c'^2 d'^1_4 e'^3_1 \clef treble fis'^1_3 gis'_1 a' b'^1_1 \bar "|"
    c'' d''^1 e'' fis''^1 gis'' a'' b''^1 c''' \bar "|"
    d'''^1 e''' fis'''^1 gis''' a'''^3 g'''! f'''! e'''^2
    \break
    % line 2
    \clef treble \key a \minor d'''4 c'''^2 b'' a''^3 g''! f''! e''^2 d'' \bar "|"
    c''^2 b' a'^3_2 g'!_1 f'!_2 e'^3_1 d'^1_4 c'^2_2 \clef bass \bar "|"
    b^1 a^0 g!^4 f! e d^0 c^4 b,
    \bar "||"
  }
}
