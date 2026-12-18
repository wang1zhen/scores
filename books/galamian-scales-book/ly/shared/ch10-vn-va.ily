\version "2.24.4"

% Chapter 10 (Broken Thirds), violin and viola: settings shared by the
% numbered snippets.

% Every printed bar starts a new measure for the accidental rules, so a
% sharp or flat is not carried across the bar line in cadenza mode.
newMeasure = \context Score \applyContext
  #(lambda (ctx)
     (ly:context-set-property! ctx 'internalBarNumber
       (1+ (ly:context-property ctx 'internalBarNumber 0))))

chTenSettings = {
  % As in the source: accidentals of one bar are cancelled in the next.
  \accidentalStyle modern
  \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
  \override Staff.KeyCancellation.break-visibility = #(vector #f #t #f)
  \set Staff.extraNatural = ##f
  \override Staff.OttavaBracket.outside-staff-priority = #500
}

% "Vi-" and "-de" mark the cut for the two-octave version; "*" refers to
% a footnote. Printed above the fingerings.
cutMark =
#(define-event-function (text) (markup?)
   #{ -\tweak outside-staff-priority #650 ^\markup \fontsize #-0.5 #text #})
% The star goes above the cut mark (C major) or between it and the
% fingering (E major), as printed.
footStar = -\tweak outside-staff-priority #660 ^\markup \fontsize #-0.5 "*"
footStarLow = -\tweak outside-staff-priority #640 ^\markup \fontsize #-0.5 "*"

% Position or string label below the first note (e.g. "III" under "II").
lowerLabel =
#(define-event-function (finger text) (markup? markup?)
   #{ _\markup \center-column { \fontsize #-3 \bold #finger \vspace #0.15 \fontsize #-1 #text } #})

% A finger number with a circled R to its right; only the digit is centered.
fingerR =
#(define-event-function (finger) (markup?)
   #{ ^\markup \fontsize #-3 \bold \concat { \transparent \circle "R" #finger \circle "R" } #})
