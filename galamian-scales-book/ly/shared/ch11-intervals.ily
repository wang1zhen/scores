\version "2.24.4"

% Chapter 11 (Broken Fourths, Fifths and Sixths): settings and marks shared
% by the numbered snippets of all three instruments.

% Every printed bar starts a new measure for the accidental rules.
newMeasure = \context Score \applyContext
  #(lambda (ctx)
     (ly:context-set-property! ctx 'internalBarNumber
       (1+ (ly:context-property ctx 'internalBarNumber 0))))

chElevenSettings = {
  \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
  \override Staff.OttavaBracket.outside-staff-priority = #500
}

% Position label below the first note, under its lower fingering (may be "").
lowerLabel =
#(define-event-function (finger text) (markup? markup?)
   #{ _\markup \center-column { \fontsize #-3 \bold #finger \vspace #0.15 \fontsize #-1 #text } #})

% A finger number with a circled R to its right, above (fingerR) or below
% (fingerRLow); only the digit is centred on the note.
fingerR =
#(define-event-function (finger) (markup?)
   #{ ^\markup \fontsize #-3 \bold \concat { \transparent \circle "R" #finger \circle "R" } #})
fingerRLow =
#(define-event-function (finger) (markup?)
   #{ _\markup \fontsize #-3 \bold \concat { \transparent \circle "R" #finger \circle "R" } #})

% Number of a fingering ("1)", "2)") printed inside the staff before the
% first note, level with the upper (rowLabel) or lower (rowLabelLow) half.
rowLabel =
#(define-event-function (text) (markup?)
   #{ -\tweak X-offset #-0.6 -\tweak Y-offset #1.2 -\tweak outside-staff-priority ##f
      -\tweak self-alignment-X #LEFT
      ^\markup \fontsize #-1 #text #})
rowLabelLow =
#(define-event-function (text) (markup?)
   #{ -\tweak X-offset #-0.6 -\tweak Y-offset #-1.9 -\tweak outside-staff-priority ##f
      -\tweak self-alignment-X #LEFT
      _\markup \fontsize #-1 #text #})
% Room for the row labels between the clef and the first note.
% Used on a spacer before the first note: s4\rowLabel "1)".

% The extension sign: a vertical stroke with a horizontal one to its right.
extSign = \markup \with-dimensions #'(0 . 2.6) #'(0 . 2.2)
  \override #'(thickness . 1.5)
  \combine \draw-line #'(0 . 2.2) \translate #'(0 . 1.1) \draw-line #'(2.6 . 0)
extUp = -\tweak outside-staff-priority #500 ^\extSign
extDown = -\tweak outside-staff-priority #500 _\extSign

% Cello: the thumb sign in place of a finger number.
th = ^\thumbSign
thd = _\thumbSign

% Diamond (ghost) notehead for the fingers that only touch the string.
ghost = \once \override NoteHead.style = #'harmonic

% String names at the start of a line: in italics (cello), or followed by
% the extension sign (violin and viola fingering 4).
stringMark =
#(define-music-function (text) (string?)
   #{ \textMark \markup \italic #text #})
stringExtMark =
#(define-music-function (text) (string?)
   #{ \textMark \markup \concat { #text \hspace #1.2 \raise #0.2 \extSign } #})

% Apply the same finger size to both voices in the short, stemmed examples.
intervalExample = \with {
  \override Fingering.font-size = #-2
  \override Fingering.padding = #0.65
  \override Fingering.staff-padding = #1.15
  \override Fingering.font-encoding = #'latin1
  \override Fingering.font-series = #'bold
  \override TextScript.font-size = #-1
}
