\version "2.24.4"

% Chapter 12 (The Chromatic Scale), violin and viola: marks shared by the
% snippets.

% Every printed bar starts a new measure for the accidental rules, so a
% sharp or flat is not carried across the bar line in cadenza mode.
newMeasure = \context Score \applyContext
  #(lambda (ctx)
     (ly:context-set-property! ctx 'internalBarNumber
       (1+ (ly:context-property ctx 'internalBarNumber 0))))

% String crossings of the lower fingering, printed below the staff.
% crossIn: the string letter over a horizontal stroke that ends in a
% vertical one at the note (the first note on the new string).
% crossOut: a vertical stroke at the note with a horizontal stroke to the
% right (the last note before the crossing).  Only the vertical stroke
% counts for the alignment, so the stroke sits under the note's centre.
crossInMarkup =
#(define-scheme-function (letter) (markup?)
   #{ \markup \with-dimension #X #'(-0.3 . 0.3)
      \center-column {
        \fontsize #-1 #letter
        \with-dimension #X #'(-0.1 . 0.1)
        \override #'(thickness . 1.4)
        \combine \draw-line #'(0 . 2.4)
                 \translate #'(-3.2 . 1.2) \draw-line #'(3.2 . 0)
      } #})
crossOutMarkup = \markup \with-dimension #X #'(-0.1 . 0.1)
  \override #'(thickness . 1.4)
  \combine \draw-line #'(0 . 2.4) \translate #'(0 . 1.2) \draw-line #'(3.2 . 0)

crossIn = #(define-event-function (letter) (markup?)
  #{ -\tweak staff-padding #4.2 -\tweak outside-staff-priority #600
     _\crossInMarkup #letter #})
crossOut = #(define-event-function () ()
  #{ -\tweak staff-padding #6.4 -\tweak outside-staff-priority #600
     _\crossOutMarkup #})

% A string letter above the staff, at the size of the position numerals.
stringUp = #(define-event-function (letter) (markup?)
  #{ -\tweak outside-staff-priority #600 ^\markup \fontsize #-1 #letter #})

% Two numbers stacked on one side of the note, the first one on top.
su = #(define-event-function (upper lower) (markup? markup?)
  #{ ^\markup \fontsize #-3 \bold \center-column { #upper #lower } #})
sd = #(define-event-function (upper lower) (markup? markup?)
  #{ _\markup \fontsize #-3 \bold \center-column { #upper #lower } #})

\layout {
  \context {
    \Staff
    % Finger markups at the size of the plain fingerings.
    explicitKeySignatureVisibility = #end-of-line-invisible
    \override OttavaBracket.outside-staff-priority = #500
  }
}
