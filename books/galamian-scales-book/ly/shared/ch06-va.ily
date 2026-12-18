\version "2.24.4"

% Chapter 6 (Arpeggios in One Position), viola: marks used by several snippets.

% Real measures (hidden time signature) so that accidentals are forgotten at
% each bar line, as in the source; \stemlessScales starts a cadenza.
chSixSettings = {
  \cadenzaOff
  \accidentalStyle modern
  \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
  \override Staff.KeyCancellation.break-visibility = #(vector #f #t #f)
  \set Staff.extraNatural = ##f
}

% The source's extension marks below the staff: a vertical stroke with a
% horizontal one to its left (before the first note of a bar, or after the
% last note) or to its right (at a note).  Zero width, so the note spacing
% and the centring of the fingerings stay as they are.
#(define (ch06-ext-mark tick-x line-from line-to)
   (markup #:with-dimensions '(0 . 0) '(-1.6 . 1.3)
           #:path 0.16
           (list (list 'moveto line-from 0) (list 'lineto line-to 0)
                 (list 'moveto tick-x -1.6) (list 'lineto tick-x 1.3))))

extBefore = \tweak outside-staff-priority #1000 \tweak staff-padding #3.4
  -\markup #(ch06-ext-mark -1.5 -3.8 -1.5)
extAfter = \tweak outside-staff-priority #1000 \tweak staff-padding #3.4
  -\markup #(ch06-ext-mark 2.1 -0.2 2.1)
extStart = \tweak outside-staff-priority #1000 \tweak staff-padding #3.4
  -\markup #(ch06-ext-mark -0.4 -0.4 3.4)

% A finger number with the footnote star to its left; only the digits
% determine the horizontal centring.
#(define-markup-command (starFinger layout props col) (markup-list?)
   (let ((digits (make-center-column-markup col)))
     (interpret-markup layout props
       (markup #:fontsize -3 #:bold
               (make-with-dimensions-from-markup
                 digits
                 (make-overlay-markup
                   (list digits
                         (make-translate-markup '(-2.6 . 0) "*"))))))))

% A bracket above a group of notes (one fingering group in the source).
\layout {
  \context {
    \Voice
    \consists "Horizontal_bracket_engraver"
    \override HorizontalBracket.direction = #UP
    \override HorizontalBracket.outside-staff-priority = #1000
    \override HorizontalBracket.bracket-flare = #'(0 . 0)
    \override HorizontalBracket.edge-height = #'(1.0 . 1.0)
  }
}
