\version "2.24.4"
\include "ly/shared/exercise.ily"

% E-Flat Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key ees \major ees,4^2_1 f,^4_2 g,^0_4 aes,^1 bes, c d^0 ees^1 \bar "|"
    f g^1 aes bes c'^1 d' ees' f'^1 \clef treble \bar "|"
    g'^\markup \fontsize #-3 \bold \center-column { "(3)" "2" } aes'^1 bes' c''^1 d'' ees'' f''^1 g'' \bar "|"
    aes''^1 bes'' c'''^1 d''' ees'''^3 d''' c''' bes''^2
    \break
    % line 2
    \clef treble \key ees \major aes''4 g''^2 f'' ees''^3 d'' c'' bes'^2 aes' \clef bass \bar "|"
    g'^\markup \fontsize #-3 \bold \center-column { "(3)" "2" } f' ees'^4 d' c' bes^4 aes g \bar "|"
    f^2 ees d^0 c^4 bes, aes, g,^0_4 f,^4_2
    \bar "||"
  }
}
