\version "2.24.4"

% Common floors keep successive digits on one rail within the staff range.
% Leave vertical placement to LilyPond beyond it (ledger lines and slurs).
% Custom finger markups have a local -3 step. Raising TextScript by one
% gives them the same effective size as native fingerings.
fingerPlacement = {
  \override Fingering.font-size = #-2
  \override Fingering.padding = #0.65
  \override Fingering.staff-padding = #1.15
  \override Fingering.font-encoding = #'latin1
  \override Fingering.font-series = #'bold
  \override TextScript.font-size = #1
  \override TextScript.padding = #0.65
  \override TextScript.staff-padding = #1.15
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
             #:override '(baseline-skip . 2.05)
             rows)))
