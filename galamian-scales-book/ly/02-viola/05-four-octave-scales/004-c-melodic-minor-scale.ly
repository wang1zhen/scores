\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key c \minor
    c4 d ees f g^0 a b c'_1
    \bar "|"
    d'^0_2 ees' f' g'_1 a'^0 b' c'' d''
    \bar "|"
    \clef treble ees''^1 f'' g''^1_1 a'' b''^1 c'''_1 d'''^1 ees'''_1
    \bar "|"
    f'''^1 g'''_1 a''' b''' c''''^4_3 bes'''^3_2 aes''' g'''^3_3
    \bar "|"
    \break

    \clef treble \key c \minor
    f''' ees''' d'''^3_3 c''' bes'' aes''^4_4 g'' f''
    \bar "|"
    \clef alto ees'' d''^3_3 c'' bes' aes' g' f' ees'
    \bar "|"
    d' c' bes aes g f ees d
    \bar "||"
  }
}
