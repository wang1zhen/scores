\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Chapter 13 primary patterns, groups of twelve (as Chapters 2 and 12): one
% slur over each group of twelve; in 6/8 the sixteenths are beamed in pairs
% as in the source.

\score {
  \new Staff \with {
    \override StaffSymbol.transparent = ##t
    \remove "Clef_engraver"
  } \relative e' {
    \numericTimeSignature
    \time 4/4
    \tuplet 3/2 { e8( e e }
    \tuplet 3/2 { e8 e e }
    \tuplet 3/2 { e8 e e }
    \tuplet 3/2 { e8 e e) }
    \bar "||"

    \time 3/4
    e16( [ e e e ] e[ e e e ] e[ e e e ])
    \bar "||"

    \time 6/8
    \set subdivideBeams = ##t
    \set baseMoment = #(ly:make-moment 1/8)
    e16( [ e e e e e ] e[ e e e e e ])
    \bar "||"
  }
}
