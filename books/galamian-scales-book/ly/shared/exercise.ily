\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

% Shared settings for the stemless exercises of Chapters 1, 2, 4–6 and 8–14.
% The pitch material remains in the numbered chapter files.

\layout {
  \context {
    \Score
    \override TextMark.font-size = #-1
    \override TextMark.self-alignment-X = #LEFT
    \override TextMark.outside-staff-priority = #800
    \override TextMark.padding = #1.0
    \override TextMark.staff-padding = #2.5
  }
  \context {
    \Staff
    \override OttavaBracket.padding = #0.6
    % Each line is a separate exercise: no courtesy clef at the end of a line.
    explicitClefVisibility = #end-of-line-invisible
    explicitKeySignatureVisibility = #end-of-line-invisible
  }
}

% Cello thumb-position sign, sized like the printed finger numbers.
thumbSign = \markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }

% A finger number above another (two alternatives on one side of the note).
#(define-markup-command (fingerStack layout props upper lower) (markup? markup?)
   (interpret-markup layout props
     (markup #:fontsize -3 #:bold #:center-column (upper lower))))

% String names and similar cues printed in small italics.
#(define-markup-command (cue layout props text) (markup?)
   (interpret-markup layout props (markup #:fontsize -2 #:italic text)))

% Position or exercise label at the start of a line.
positionMark =
#(define-music-function (text) (markup?)
   #{ \textMark \markup \fontsize #0 #text #})

% Text such as "etc." at the end of an incomplete example.
etcMark = \markup \fontsize #-2 \italic "etc."
