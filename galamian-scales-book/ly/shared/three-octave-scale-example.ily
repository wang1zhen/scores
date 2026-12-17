\version "2.24.4"
\include "ly/shared/three-octave-scales.ily"

% Shared engraving settings for every stemless three-octave scale example.
% The pitch material remains in the numbered chapter files.

\paper {
  system-system-spacing = #'((basic-distance . 11.5)
                             (minimum-distance . 8.0)
                             (padding . 0.5)
                             (stretchability . 0))
}

\layout {
  \context {
    \Score
    \override SpacingSpanner.uniform-stretching = ##t
    \override BarNumber.stencil = ##f
  }
  \context {
    \Staff
    \override Fingering.font-size = #-3
    \override Fingering.padding = #0.45
    \override Clef.full-size-change = ##t
    \remove "Time_signature_engraver"
  }
}
