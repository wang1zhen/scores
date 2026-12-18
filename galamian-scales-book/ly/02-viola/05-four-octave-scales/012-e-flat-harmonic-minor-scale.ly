\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key ees \minor
    ees4^1_2 f ges^1 aes bes ces' d' ees'
    \bar "|"
    f' ges' aes'_1 bes' ces'' d'' ees'' f''
    \bar "|"
    \clef treble ges''^1 aes''_1 bes'' ces'''^1 d'''_1 ees'''^1 f''' ges'''^1_1
    \bar "|"
    aes''' bes'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(1)" "3" } ces''''^2_2 d'''' ees''''^3_3 d''''^3_3 ces'''' bes'''^3_3
    \bar "|"
    \break

    \clef treble \key ees \minor
    aes''' ges''' f'''^3_3 ees''' d''' ces'''^3_3 bes'' aes''
    \bar "|"
    ges''^4_4 f'' \clef alto ees'' d'' ces'' bes' aes' ges'
    \bar "|"
    f'_2 ees' d' ces' bes aes ges f^2
    \bar "||"
  }
}
