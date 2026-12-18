\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key d \minor
    d4 e f g a b cis' d'
    \bar "|"
    e' f' g'^1 a'_1 b' cis'' d''^1 e''^2
    \bar "|"
    \clef treble f''^3 g''^1 a''^2_1 b'' cis'''^1 d'''_1 e'''^1 f'''
    \bar "|"
    g'''^1_1 a''' b''' cis'''' d''''^4_4 c''''^3_3 bes'''^2 a'''^3_3
    \bar "|"
    \break

    \clef treble \key d \minor
    g'''^2 f'''^1 e'''^3_3 d''' c''' bes''^3_4 a'' g''
    \bar "|"
    \clef alto f''^3 e''_4 d'' c'' bes' a' g' f'
    \bar "|"
    e' d' c' bes a g f e^2
    \bar "||"
  }
}
