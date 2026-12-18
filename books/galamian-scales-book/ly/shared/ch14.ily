\version "2.24.4"
\include "ly/shared/ch13.ily"

% The last note of the cell also begins the connecting interval.
cellStart = -\tweak direction #DOWN \startGroup
cellEnd = \stopGroup
gapStart = \startTextSpan
gapEnd = \stopTextSpan
\layout {
  \context {
    \Voice
    \override HorizontalBracket.direction = #DOWN
    \override TextSpanner.style = #'line
    \override TextSpanner.bound-details.left.text = \markup \draw-line #'(0 . -0.7)
    \override TextSpanner.bound-details.right.text = \markup \draw-line #'(0 . -0.7)
    \override TextSpanner.bound-details.left.padding = #0
    \override TextSpanner.bound-details.right.padding = #0
    \override TextSpanner.staff-padding = #1.6
    \override TextSpanner.outside-staff-priority = #750
  }
}
