\version "2.24.4"

% Chapter 9 (Arpeggios on One String), violin and viola: fingering marks
% used by several snippets.

% Every printed bar starts a new measure for the accidental rules, so a
% sharp or flat is not carried across the bar line in cadenza mode.
newMeasure = \context Score \applyContext
  #(lambda (ctx)
     (ly:context-set-property! ctx 'internalBarNumber
       (1+ (ly:context-property ctx 'internalBarNumber 0))))

% A finger text above (tu) or below (td) the note, e.g. "(3)".
tu = #(define-event-function (text) (markup?)
  #{ ^\markup \fontsize #-3 \bold #text #})
td = #(define-event-function (text) (markup?)
  #{ _\markup \fontsize #-3 \bold #text #})

% One half of a pair of parentheses spanning two notes, above or below.
gu = #(define-event-function (text) (string?)
  #{ ^\markup \fontsize #-3 \bold \groupFinger #text #})
gd = #(define-event-function (text) (string?)
  #{ _\markup \fontsize #-3 \bold \groupFinger #text #})

% Two numbers stacked on one side of the note, the first one on top.
su = #(define-event-function (upper lower) (markup? markup?)
  #{ ^\markup \fontsize #-3 \bold \center-column { #upper #lower } #})
sd = #(define-event-function (upper lower) (markup? markup?)
  #{ _\markup \fontsize #-3 \bold \center-column { #upper #lower } #})

% The harmonic alternative printed as 3 over 0 in one pair of parentheses,
% below a finger number under the note (hx) or above one over it (hxu).
harmonicAlt = \markup \parenthesize \center-column { "3" "0" }
hx = #(define-event-function (finger) (markup?)
  #{ _\markup \fontsize #-3 \bold \center-column { #finger \harmonicAlt } #})
hxu = #(define-event-function (finger) (markup?)
  #{ ^\markup \fontsize #-3 \bold \center-column { \harmonicAlt #finger } #})

% Second and third rows below the staff (the third row underlined).
fr = #(define-event-function (second third) (string? string?)
  #{ _\markup \fingerRows #second #third #})

% The source's extension mark above the staff: a vertical stroke with a
% horizontal one to its right, starting at the note.  Zero width, so the
% note spacing and the centring of the fingerings stay as they are.
extUpMarkup = \markup \with-dimensions #'(0 . 2.6) #'(0 . 2.2)
  \override #'(thickness . 1.5)
  \combine \draw-line #'(0 . 2.2) \translate #'(0 . 1.1) \draw-line #'(2.6 . 0)
extUp = -\tweak outside-staff-priority #500 ^\extUpMarkup

% Labels above a bar (viola chord names, string letters, footnote star).
barLabel = #(define-music-function (text) (markup?)
  #{ \textMark \markup \fontsize #0 #text #})

\layout {
  \context {
    \Staff
    % Finger markups at the size of the plain fingerings.
    explicitKeySignatureVisibility = #end-of-line-invisible
  }
}
