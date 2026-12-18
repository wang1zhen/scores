\version "2.24.4"
\include "ly/shared/exercise.ily"

% A-Flat Major
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key aes \major aes,4^1 bes, c des^1 ees f g^1 aes \bar "|"
    bes c'^1 des' ees' \clef treble f'^1 g'^\markup \fontsize #-3 \bold \center-column { \groupFinger "(2" "3" } aes'^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" "4" } bes'^1 \bar "|"
    c'' des''^1 ees'' f''^1 g'' aes'' bes''^1 c''' \bar "|"
    des'''^1 ees''' f'''^1 g''' aes'''^3 g''' f''' ees'''^2
    \break
    % line 2
    \clef treble \key aes \major des'''4 c'''^2 bes'' aes''^3 g'' f'' ees''^2 des'' \bar "|"
    c''^2 bes' aes'^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "4" } g'^\markup \fontsize #-3 \bold \center-column { \groupFinger "2)" "3" } f' ees'^4 des' c' \clef bass \bar "|"
    bes^4 aes g f^4 ees des c^4 bes,
    \bar "||"
  }
}
