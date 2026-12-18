\version "2.24.4"
\include "ly/shared/exercise.ily"

% F Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key f \minor f,4^1_4 g,^3_0 aes,^4_1 bes,^1 c d^4_0 e^1_1 f \bar "|"
    g aes^1 bes c' \clef treble d'^1 e' f' g'^1 \bar "|"
    aes' bes'^1 c'' d''^1 e'' f'' g''^1 aes'' \bar "|"
    bes''^1 c''' d'''^1 e''' f'''^3 ees'''! des'''! c'''^2
    \break
    % line 2
    \clef treble \key f \minor bes''4 aes''^2 g'' f''^3 ees''! des''! c''^2 bes' \bar "|"
    aes'^2 g' f'^4 ees'! des'! c'^4 bes aes \clef bass \bar "|"
    g^4 f ees! des!^4 c bes, aes,^4 g,
    \bar "||"
  }
}
