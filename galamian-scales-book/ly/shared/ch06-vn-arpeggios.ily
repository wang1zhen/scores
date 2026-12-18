\version "2.24.4"

% Helpers for the arpeggios in one position (Chapter 6).

% Every printed bar starts a new measure for the accidental rules, so a
% sharp or flat is not carried across the bar line in cadenza mode.
newMeasure = \context Score \applyContext
  #(lambda (ctx)
     (ly:context-set-property! ctx 'internalBarNumber
       (1+ (ly:context-property ctx 'internalBarNumber 0))))

% Extension marks below the staff, as printed: a vertical stroke with a
% short horizontal stroke. Only the note's centre counts for alignment.
extOpenMarkup = \markup \with-dimensions #'(-0.2 . 0.2) #'(0 . 2.2)
  \override #'(thickness . 1.5)
  \combine \draw-line #'(0 . 2.2) \translate #'(0 . 1.1) \draw-line #'(2.6 . 0)
extBeforeMarkup = \markup \with-dimensions #'(-0.2 . 0.2) #'(0 . 2.2)
  \override #'(thickness . 1.5)
  \combine \translate #'(-2.2 . 0) \draw-line #'(0 . 2.2)
           \translate #'(-4.8 . 1.1) \draw-line #'(2.6 . 0)
extBeforeStarMarkup = \markup \with-dimensions #'(-0.2 . 0.2) #'(0 . 2.2)
  \override #'(thickness . 1.5)
  \combine \combine \translate #'(-2.2 . 0) \draw-line #'(0 . 2.2)
                    \translate #'(-4.8 . 1.1) \draw-line #'(2.6 . 0)
           \translate #'(-4.2 . 2.6) \fontsize #-2 "*"
extAfterMarkup = \markup \with-dimensions #'(-0.2 . 0.2) #'(0 . 2.2)
  \override #'(thickness . 1.5)
  \combine \translate #'(3.4 . 0) \draw-line #'(0 . 2.2)
           \translate #'(0.8 . 1.1) \draw-line #'(2.6 . 0)

% The marks share one level below the staff.
extOpen = -\tweak staff-padding #5 _\extOpenMarkup
extBefore = -\tweak staff-padding #5 _\extBeforeMarkup
extBeforeStar = -\tweak staff-padding #5 _\extBeforeStarMarkup
extAfter = -\tweak staff-padding #5 _\extAfterMarkup

\layout {
  \context {
    \Staff
    % Finger markups at the size of the plain fingerings.
  }
  \context {
    \Voice
    \consists "Horizontal_bracket_engraver"
    \override HorizontalBracket.direction = #UP
  }
}
