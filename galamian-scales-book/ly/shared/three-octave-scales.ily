\version "2.24.4"

% Shared engraving settings for the Galamian Chapter 3 reconstruction.
% The enclosing \lilypondfile call controls the staff size of each snippet.

\paper {
  indent = 0\mm
  short-indent = 0\mm
  ragged-last = ##f
  ragged-bottom = ##t
  print-page-number = ##f
  page-breaking = #ly:one-page-breaking
}

stemlessScales = {
  \override Fingering.font-encoding = #'latin1
  \override Fingering.font-series = #'bold
  % Match native Fingering centering, including notes with accidentals.
  \override TextScript.parent-alignment-X = #CENTER
  \override TextScript.self-alignment-X = #CENTER
  \omit Stem
  \omit Beam
  \omit Flag
  \omit Dots
  \omit TupletBracket
  \omit TupletNumber
  \override NoteHead.duration-log = #2
  \override NoteHead.font-size = #-0.15
  \override Accidental.font-size = #-0.35
  \cadenzaOn
}

% A pair of alternatives may share parentheses across consecutive notes.
% Reserve the other parenthesis's width to keep each digit centered.
#(define-markup-command (groupFinger layout props text) (string?)
   (interpret-markup layout props
     (make-concat-markup
       (if (string-prefix? "(" text)
           (list text (make-transparent-markup ")"))
           (list (make-transparent-markup "(") text)))))

% One attachment keeps II and III together even if II has no printed digit.
#(define-markup-command (fingerRows layout props second third) (string? string?)
   (define (row text underline?)
     (define (token s)
       (cond ((string=? s "R") (make-circle-markup s))
             ((and underline? (string-index s char-numeric?))
              (make-underline-markup s))
             (else s)))
     (if (string-null? text)
         (make-transparent-markup "0")
         (let ((items (map token (string-split text #\space))))
           (if (null? (cdr items))
               (car items)
               ;; Balance the width of cues on the right so only the
               ;; primary digit determines the horizontal alignment.
               (let ((cues (make-line-markup (cdr items))))
                 (make-line-markup
                   (list (make-transparent-markup cues) (car items) cues)))))))
   (define rows (make-center-column-markup (list (row second #f) (row third #t))))
   (interpret-markup layout props
     (markup #:fontsize -3 #:bold
             #:override '(word-space . 0.3)
             #:override '(baseline-skip . 1.85)
             rows)))
