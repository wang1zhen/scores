\version "2.24.4"
\include "ly/shared/three-octave-scales.ily"

arpeggioLayout = \layout {
  \context {
    \Score
    \override BarNumber.stencil = ##f
    \override SpacingSpanner.uniform-stretching = ##t
    \override TextMark.font-size = #-1
    \override TextMark.self-alignment-X = #LEFT
    \override TextMark.outside-staff-priority = #800
    \override TextMark.padding = #1.3
    \override TextMark.staff-padding = #3.5
  }
  \context {
    \Staff
    explicitKeySignatureVisibility = #begin-of-line-visible
    \override KeyCancellation.break-visibility = #begin-of-line-visible
    \override Fingering.font-size = #-3
    \override Fingering.padding = #0.55
    \override Clef.full-size-change = ##t
    \override OttavaBracket.padding = #0.6
    \remove "Time_signature_engraver"
  }
}
