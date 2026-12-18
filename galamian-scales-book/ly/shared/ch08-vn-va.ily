\version "2.24.4"
\include "ly/shared/exercise.ily"

% Chapter 8 (Four-Octave Arpeggios), violin and viola.
%
% String names with an extension line are spanners, so the line follows the
% printed spacing.  The row below the staff uses TextSpanner, the row above a
% TrillSpanner restyled as a plain line, so both rows can run at once.
%   note\strBelow "D" ... note\strBelowEnd     letter and line below
%   note\strLone "E"  next\strBelowEnd         letter alone in the lower row
%   note\strAbove "A" ... note\strAboveEnd     letter and line above

chEightSetup = {
  \stemlessScales
  \accidentalStyle forget
  \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
  \set Staff.extraNatural = ##f
  % A new key starts each new line; no cancellation at the end of the previous one.
  \override Staff.KeyCancellation.break-visibility = #all-invisible
  \override Staff.OttavaBracket.outside-staff-priority = #500
  \override TextSpanner.style = #'line
  \override TextSpanner.font-size = #-2
  \override TextSpanner.font-shape = #'upright
  \override TextSpanner.bound-details.left.stencil-align-dir-y = #CENTER
  \override TextSpanner.bound-details.left.padding = #0.4
  \override TextSpanner.bound-details.right.padding = #0.8
  \override TextSpanner.thickness = #0.8
  \override TextSpanner.outside-staff-priority = #600
  \override TrillSpanner.style = #'line
  \override TrillSpanner.font-size = #-2
  \override TrillSpanner.bound-details.left.stencil-align-dir-y = #CENTER
  \override TrillSpanner.bound-details.left.padding = #0.4
  \override TrillSpanner.bound-details.right.padding = #0.8
  \override TrillSpanner.bound-details.right.text = ##f
  \override TrillSpanner.thickness = #0.8
  \override TrillSpanner.outside-staff-priority = #480
}

strBelow = #(define-event-function (s) (string?)
  #{ -\tweak direction #DOWN -\tweak bound-details.left.text #s \startTextSpan #})
strLone = #(define-event-function (s) (string?)
  #{ -\tweak direction #DOWN -\tweak style #'none -\tweak bound-details.left.text #s \startTextSpan #})
strBelowEnd = \stopTextSpan
strAbove = #(define-event-function (s) (string?)
  #{ -\tweak direction #UP -\tweak bound-details.left.text #s \startTrillSpan #})
strAboveEnd = \stopTrillSpan

% Final whole note (\stemlessScales otherwise prints filled heads).
wholeNote = \once \override NoteHead.duration-log = #0

% One parenthesis spanning two stacked alternatives, e.g. "(0" over "3".
% The closing parenthesis is reserved so the digits stay centred.
#(define-markup-command (pstack layout props upper lower) (string? string?)
   (interpret-markup layout props
     (markup #:concat
             (#:vcenter #:scale '(1 . 1.9) "("
              #:vcenter #:center-column (upper lower)
              #:vcenter #:transparent #:scale '(1 . 1.9) ")"))))
