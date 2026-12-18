\version "2.24.4"

% Chapter 13 (The Whole-Tone Scale), all instruments: marks shared by the
% snippets.

% Every printed bar starts a new measure for the accidental rules, so a
% sharp or flat is not carried across the bar line in cadenza mode.
newMeasure = \context Score \applyContext
  #(lambda (ctx)
     (ly:context-set-property! ctx 'internalBarNumber
       (1+ (ly:context-property ctx 'internalBarNumber 0))))

% String letters: above the staff for the upper fingering (sa), below the
% staff for the lower one (sb).  Placed outside the finger numbers.
sa = #(define-event-function (letter) (markup?)
  #{ -\tweak outside-staff-priority #600 ^\markup \fontsize #-1 #letter #})
sb = #(define-event-function (letter) (markup?)
  #{ -\tweak outside-staff-priority #600 _\markup \fontsize #-1 #letter #})

% Two numbers stacked above the note, the first one on top, e.g. "(2)" over "4".
su = #(define-event-function (upper lower) (markup? markup?)
  #{ ^\markup \fontsize #-3 \bold \center-column { #upper #lower } #})

% Final whole note (\stemlessScales otherwise prints a filled head).
wholeNote = \once \override NoteHead.duration-log = #0

\layout {
  \context {
    \Voice
    \consists "Horizontal_bracket_engraver"
    \override HorizontalBracket.direction = #UP
    \override HorizontalBracket.outside-staff-priority = #700
    \override HorizontalBracket.bracket-flare = #'(0 . 0)
    \override HorizontalBracket.shorten-pair = #'(-0.6 . -0.6)
    \override HorizontalBracket.padding = #1.0
  }
  \context {
    \Staff
    % Finger markups at the size of the plain fingerings.
    explicitKeySignatureVisibility = #end-of-line-invisible
    \override OttavaBracket.outside-staff-priority = #500
  }
}
