\version "2.24.4"

% Chapter 2 (Scales on One String): "continue with the same finger" lines.
%
% The source draws a thin line from a finger number along the notes to show
% that the finger slides on.  Each row of fingerings (above, below) has at most
% one open line.  A line starts at a fingering written with \fl and ends at the
% next fingering in the same row, usually an invisible anchor \fe on the last
% note the finger plays.  \fr is an invisible anchor that ends a line and
% starts a new one, for the bend at the turn of the scale.  The line itself is
% LilyPond's FingerGlideSpanner, so it follows the slope of the passage as in
% the source.
%
%   a4^\fl 1   b   c'   d'^\fe        a line above, from "1" to d'
%   d'_\fl 4   e'  f'_\fr  e'  d'_\fe a line below that bends at f'
%   \fth                              a thumb sign as a fingering (cello)
%   \fl 0                             a thumb sign that starts a line
%   \fg \markup ...                   any other text set as a fingering, e.g.
%                                     parentheses spanning several notes

#(define (ch02-finger digit role)
   (let ((ev (make-music 'FingeringEvent 'digit (max digit 1))))
     (if (= digit 0)
         (set! (ly:music-property ev 'tweaks)
               (list (cons 'text
                           (markup #:fontsize 4 #:musicglyph "scripts.thumb")))))
     (if role (set! (ly:music-property ev 'ch02-line) role))
     ev))

#(define (ch02-anchor role)
   (let ((ev (ch02-finger 1 role)))
     (set! (ly:music-property ev 'tweaks)
           (cons (cons 'transparent #t) (ly:music-property ev 'tweaks)))
     ev))

fl = #(define-event-function (digit) (index?) (ch02-finger digit 'start))
fe = #(define-event-function () () (ch02-anchor 'end))
fr = #(define-event-function () () (ch02-anchor 'start))
fth = #(define-event-function () () (ch02-finger 0 #f))
fg = #(define-event-function (text) (markup?)
        (make-music 'FingeringEvent 'digit 1
                    'tweaks (list (cons 'text text))))

#(define (ch02-finger-line-engraver context)
   (let ((open '()))
     (make-engraver
      (acknowledgers
       ((finger-interface engraver grob source-engraver)
        (let* ((cause (event-cause grob))
               (dir (if cause (ly:event-property cause 'direction 0) 0))
               (role (and cause (ly:event-property cause 'ch02-line #f)))
               (line (assv-ref open dir)))
          (if line
              (begin
                (ly:spanner-set-bound! line RIGHT grob)
                (ly:engraver-announce-end-grob engraver line grob)
                (set! open (assv-remove! open dir))))
          (if (eq? role 'start)
              (let ((new (ly:engraver-make-grob engraver 'FingerGlideSpanner grob)))
                (ly:spanner-set-bound! new LEFT grob)
                (set! open (acons dir new open))))))))))

\layout {
  \context {
    \Voice
    \consists #ch02-finger-line-engraver
    \override FingerGlideSpanner.thickness = #1.1
    \override FingerGlideSpanner.bound-details.left.padding = #0.35
    \override FingerGlideSpanner.bound-details.right.padding = #0.1
  }
}
