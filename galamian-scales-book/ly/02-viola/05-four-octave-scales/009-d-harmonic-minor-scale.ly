\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key d \minor
    d4 e f^1_3 g a bes cis' d'
    \bar "|"
    e' f' g' a'_1 bes'^1 cis'' d'' e''
    \bar "|"
    \clef treble f'' g'' a''_1 bes''^1 cis''' d'''^1_1 e''' f'''^1
    \bar "|"
    g'''_1 a'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" } bes'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "2)" \transparent "1" } cis''''^3 d''''^4_4 cis''''^3_4 bes''' a'''^3
    \bar "|"
    \break

    \clef treble \key d \minor
    g''' f'''_3 e'''^3 d''' cis'''_3 bes''^3 a'' g''_3
    \bar "|"
    \clef alto f''^4 e'' d'' cis'' bes' a' g' f'
    \bar "|"
    e' d' cis'_\markup \fontsize #-3 \bold \center-column { "3" \groupFinger "(4" } bes_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "2)" } a^1 g f e
    \bar "||"
  }
}
