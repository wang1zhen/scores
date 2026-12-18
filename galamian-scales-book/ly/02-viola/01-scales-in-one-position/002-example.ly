\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \clef alto \key d \major \textMark \markup \fontsize #-1 "D Major" d4 e fis g a b cis' d'
    \bar "|" e' fis' g' a' b' cis'' d'' e'' s4^\etcMark \bar "||"
    \key f \minor \textMark \markup \fontsize #-1 "F Harmonic Minor" f g aes bes c' des' e' f'
    \bar "|" g' aes' bes' c'' des'' e'' f'' g'' s4^\etcMark \bar "||"
  }
}
