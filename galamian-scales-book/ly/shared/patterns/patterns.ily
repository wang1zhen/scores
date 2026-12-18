\version "2.24.4"
\include "ly/shared/three-octave-scales.ily"

% Rhythm-only "Primary Patterns" lines shown at the head of each chapter.

\layout {
  \context {
    \Staff
    \override Clef.full-size-change = ##t
    \remove "Clef_engraver"
    \override StaffSymbol.transparent = ##t
    \override TimeSignature.font-size = #-0.4
    \override TupletNumber.font-size = #-2
    \override TupletBracket.bracket-visibility = ##f
    \override Slur.height-limit = #1.8
    \override BarLine.hair-thickness = #1.0
  }
  \context {
    \Score
    \override BarNumber.stencil = ##f
  }
}
