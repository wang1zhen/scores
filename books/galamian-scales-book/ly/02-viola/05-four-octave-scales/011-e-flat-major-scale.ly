\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key ees \major
    ees4^1_2 f g aes bes c' d' ees'
    \bar "|"
    f' g' aes'^1_1 bes' c'' d'' ees'' f''
    \bar "|"
    \clef treble g''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" }_3 aes''^\markup \fontsize #-3 \bold \center-column { "1" \transparent "1" }_1 bes''^1_2 c'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" }_3 d'''^1_1 ees''' f'''^1 g'''_1
    \bar "|"
    aes'''^1 bes'''_3 c''''_2 d'''' ees''''^4_3 d''''^4_3 c'''' bes'''_3
    \bar "|"
    \break

    \clef treble \key ees \major
    aes'''_2 g'''^3 f'''_3 ees''' d'''^3 c'''_3 bes'' aes''^4
    \bar "|"
    g''_4 f'' \clef alto ees'' d''^2 c'' bes' aes' g'_3
    \bar "|"
    f' ees' d' c' bes aes g f
    \bar "||"
  }
}
