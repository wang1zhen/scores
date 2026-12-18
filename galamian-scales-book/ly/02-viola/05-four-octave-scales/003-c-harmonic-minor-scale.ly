\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key c \minor
    c4 d ees f g^0 aes b c'_1
    \bar "|"
    d'_2 ees' f' g'_1 aes'^1 b' c'' d''
    \bar "|"
    \clef treble ees'' f'' g''_1 aes''^1 b'' c'''^1_1 d''' ees'''^1
    \bar "|"
    f'''_1 g'''^1 aes''' b''' c''''^4_4 b'''^3_4 aes''' g'''^3
    \bar "|"
    \break

    \clef treble \key c \minor
    f''' ees'''_3 d'''^3 c''' b''_3 aes''^3 g'' f''_3
    \bar "|"
    \clef alto ees''^\markup \fontsize #-3 \bold \center-column { "A" "4" }_2 d'' c'' b' aes' g'_3 f' ees'
    \bar "|"
    d' c' b_2 aes g f ees d
    \bar "||"
  }
}
