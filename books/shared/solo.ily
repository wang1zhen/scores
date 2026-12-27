\version "2.24.4"

% One place for both staff sizes: 20 for the music, 18 for bowing examples.
#(define solo-standard-size 20)
#(define solo-pattern-size 18)
#(set-global-staff-size solo-standard-size)

% "(2)" and similar alternatives, set as real fingerings.
fing = #(define-event-function (text) (markup?)
  (make-music 'FingeringEvent 'digit 1 'tweaks (list (cons 'text text))))

% Flat above or below a trill sign.
% Used as c^\trillFlat, c^\trillNatural, c_\trillSharp.
trillFlat = \markup \center-column { \teeny \flat \musicglyph "scripts.trill" }
trillDoubleFlat = \markup \center-column { \teeny \doubleflat \musicglyph "scripts.trill" }
trillNatural = \markup \center-column { \teeny \natural \musicglyph "scripts.trill" }
trillParen = \markup \concat { "(" \hspace #0.4 \musicglyph "scripts.trill" ")" }
trillSharp = \markup \center-column { \teeny \sharp \musicglyph "scripts.trill" }

% A bar of any length without printing a time signature, for cadenzas: \hiddenTime 43/32
hiddenTime = #(define-music-function (fraction) (fraction?) #{
  \once \omit Staff.TimeSignature
  \time #fraction
#})

% \barLength 47/16 sets a longer bar and keeps the printed time signature.
barLength = #(define-music-function (fraction) (fraction?) #{
  \set Timing.measureLength = #((if (ly:version? >= '(2 25 0)) / ly:make-moment) (car fraction) (cdr fraction))
#})

% A printed bar split in two: \continueBar before the second part keeps its number.
continueBar = \context Score \applyContext #(lambda (context)
  (ly:context-set-property! context 'currentBarNumber
    (1- (ly:context-property context 'currentBarNumber))))

% Numbered endings: \ending "1." before the first note, \endingStop after the last bar line.
ending = #(define-music-function (name) (string?) #{
  \context Score \applyContext #(lambda (context)
    (let ((now (ly:context-property context 'repeatCommands)))
      (ly:context-set-property! context 'repeatCommands
        (append (if (list? now) now '()) (list (list 'volta name))))))
#})
endingStop = \set Score.repeatCommands = #'((volta #f))

% \onString "G" d'1\startTextSpan ... \stopTextSpan   dashed line above
% \hold "2" f'16\startTextSpan ... \stopTextSpan      solid line below: keep the finger down
% \spanBelow and \holdAbove are the same lines on the other side.
% \holdParen does the same with parentheses around the finger and its line.
onString = #(define-music-function (name) (string?) #{
  \once \override TextSpanner.direction = #UP
  \once \override TextSpanner.style = #'dashed-line
  \once \override TextSpanner.font-shape = #'upright
  \once \override TextSpanner.bound-details.left.text = \markup \fontsize #-0.5 #name
#})
spanBelow = #(define-music-function (name) (string?) #{
  \onString #name
  \once \override TextSpanner.direction = #DOWN
#})
hold = #(define-music-function (finger) (string?) #{
  \once \override TextSpanner.direction = #DOWN
  \once \override TextSpanner.style = #'line
  \once \override TextSpanner.font-shape = #'upright
  \once \override TextSpanner.bound-details.left.text = \markup \fontsize #-2.5 \bold #finger
#})
holdAbove = #(define-music-function (finger) (string?) #{
  \hold #finger
  \once \override TextSpanner.direction = #UP
#})
holdParen = #(define-music-function (finger) (string?) #{
  \hold #finger
  \once \override TextSpanner.bound-details.left.text =
    \markup \concat { \small "(" \fontsize #-2.5 \bold #finger }
  \once \override TextSpanner.bound-details.right.text = \markup \small ")"
#})

% \voiceOne and its siblings bring their own grace settings, with tiny fingerings.
#(define legible-grace (append
  (filter (lambda (x) (not (eq? (caddr x) 'direction))) score-grace-settings)
  '((Voice Fingering font-size -1))))
voiceOne = { #(context-spec-music (make-voice-props-set 0) 'Voice) \set Voice.graceSettings = #legible-grace }
voiceTwo = { #(context-spec-music (make-voice-props-set 1) 'Voice) \set Voice.graceSettings = #legible-grace }
voiceThree = { #(context-spec-music (make-voice-props-set 2) 'Voice) \set Voice.graceSettings = #legible-grace }

% In a chord with a second the pushed-out head takes its finger along, so that 1 over 4 reads as 41.
% Centre every finger on the main column of heads instead.
#(define (straight-finger grob)
  (let* ((head (ly:grob-parent grob X))
         (stem (and (grob::has-interface head 'note-head-interface) (ly:grob-object head 'stem)))
         (heads (if (ly:grob? stem) (ly:grob-array->list (ly:grob-object stem 'note-heads)) '()))
         (normal (ly:self-alignment-interface::aligned-on-x-parent grob)))
    (if (< (length heads) 2)
        normal
        (let* ((refp (ly:grob-common-refpoint-of-array stem (ly:grob-object stem 'note-heads) X))
               (places (map (lambda (h) (ly:grob-relative-coordinate h refp X)) heads))
               (main ((if (eqv? (ly:grob-property stem 'direction) UP) min max) (car places) (apply (if (eqv? (ly:grob-property stem 'direction) UP) min max) places))))
          (+ normal (- main (ly:grob-relative-coordinate head refp X)))))))

% Before a note: move its fingerings and signs clear of the rests, stems and signs of the other voices.
clearScript = {
  \once \override Fingering.outside-staff-priority = #50
  \once \override Script.outside-staff-priority = #60
}

% Before a chord: print it left of the notes that another voice starts with it.
chordLeft = \once \override NoteColumn.force-hshift = #-1.7

% \flagUp before the middle note of a beam: its own flag on a stem up, while the
% beam and the slurs pass on below (the same note on the open string).
flagUp = #(define-music-function (note) (ly:music?)
  (let ((copy (ly:music-deep-copy note)))
    (ly:music-set-property! copy 'articulations '())
    #{ << { \once \hide Stem #note } \new Voice { \voiceOne #copy } >> #}))

% \slurToLower before a half note: a slur from it to the lower voice's note an octave down, a quarter later.
slurToLower = #(define-music-function (note) (ly:music?)
  (let ((end (ly:music-transpose (ly:music-deep-copy note) (ly:make-pitch -1 0 0))))
    (ly:music-set-property! end 'articulations '())
    (ly:music-set-property! end 'duration (ly:make-duration 2))
    #{ << { $note \=2( } { s4 \once \hide NoteHead \once \hide Stem \once \override Stem.direction = #DOWN
      \once \override NoteColumn.ignore-collision = ##t $end \=2) } >> #}))

% \slurFromLower before a note after a silent start of its voice: the slur is drawn
% from the lower voice's note an eighth earlier.
slurFromLower = \shape #'((-2.6 . -1.0) (-2.2 . 0.2) (0 . 0) (0 . 0)) Slur

% Bow signs stay upright below the staff, as the prints have them (LilyPond 2.26 turns them).
% A note takes each sign once; the lower- copies let it carry the same sign on both sides.
#(define solo-scripts
  (let ((upright (map (lambda (entry)
          (if (memq (car entry) '(upbow downbow))
              (let ((sign (cddr (assq 'script-stencil (cdr entry)))))
                (cons (car entry) (acons 'script-stencil (cons 'feta (cons (cdr sign) (cdr sign)))
                  (assq-remove! (alist-copy (cdr entry)) 'script-stencil))))
              entry))
         default-script-alist)))
    (append (map (lambda (name) (cons (symbol-append 'lower- name) (assq-ref upright name)))
              '(upbow downbow staccato tenuto accent))
      upright)))
lowerUpbow = #(make-articulation 'lower-upbow)
lowerDownbow = #(make-articulation 'lower-downbow)
lowerStaccato = #(make-articulation 'lower-staccato)
lowerTenuto = #(make-articulation 'lower-tenuto)
lowerAccent = #(make-articulation 'lower-accent)

% Start a new page at these bars: \score { ... \layout { \pagesAt #'(24 51) } }.
% Bars are counted as in the source, one per line, so a pickup counts as the first.
pagesAt = #(define-scheme-function (bars) (list?) #{
  \layout { \context { \Score \consists #(lambda (context)
    (let ((todo bars) (columns '()))
      (make-engraver
        ((stop-translation-timestep engraver)
          (if (and (pair? todo) (eqv? (car todo) (ly:context-property context 'internalBarNumber))
                   (equal? ZERO-MOMENT (ly:context-property context 'measurePosition)))
              (begin (set! todo (cdr todo))
                     (set! columns (cons (ly:context-property context 'currentCommandColumn) columns)))))
        ((finalize engraver)
          (if (pair? todo) (ly:warning "no bar ~a to start a page" (car todo)))
          (for-each (lambda (column)
              (ly:grob-set-property! column 'line-break-permission 'force)
              (ly:grob-set-property! column 'page-break-permission 'force)) columns))))) } }
#})

plainTriplets = { \omit TupletNumber \omit TupletBracket }
numberedTriplets = { \undo \omit TupletNumber \undo \omit TupletBracket }

\paper {
  #(set-paper-size "a4")
  top-margin = 10\mm
  bottom-margin = 10\mm
  two-sided = ##t
  binding-offset = 0\mm
  inner-margin = 17\mm
  outer-margin = 11\mm
  indent = 0\mm
  short-indent = 0\mm
  ragged-last = ##f
  ragged-last-bottom = ##t
  system-system-spacing.basic-distance = #10
  system-system-spacing.minimum-distance = #7
  system-system-spacing.padding = #1.3
  scoreTitleMarkup = \markup \column {
    \vspace #0.8
    \fill-line { \fontsize #4 \bold \fromproperty #'header:number }
    \fill-line { \fontsize #4 \bold \fromproperty #'header:suite }
    \fill-line { \fontsize #1.5 \bold \fromproperty #'header:movement \null }
  }
  oddHeaderMarkup = ##f
  evenHeaderMarkup = ##f
  oddFooterMarkup = \markup \fill-line { \small \fromproperty #'page:page-number-string }
  evenFooterMarkup = \oddFooterMarkup
}

\layout {
  \context {
    \Score
    scriptDefinitions = #solo-scripts
    % Grace notes shrink their fingerings too; keep those digits legible.
    graceSettings = #(append score-grace-settings '((Voice Fingering font-size -1)))
    \override BarNumber.font-size = #-2
    \override BarNumber.padding = #0.8
    % Number every line, the first one included.
    barNumberVisibility = #all-bar-numbers-visible
    % A pickup line reads 1, not (1).
    barNumberFormatter = #(lambda (number position alternative context) (number->string number))
    \override BarNumber.break-visibility = #begin-of-line-visible
    \override MetronomeMark.padding = #1.4
  }
  \context {
    \Staff
    % \arpeggio on the chords of two voices prints one line through both.
    \consists Span_arpeggio_engraver
    connectArpeggios = ##t
  }
  \context {
    \Voice
    \override Fingering.font-size = #-2
    \override Fingering.X-offset = #straight-finger
    % Keep a finger clear of a lone stem or flag, as the prints do.
    \override Fingering.add-stem-support = ##t
    \override Fingering.font-encoding = #'latin1
    \override Fingering.font-series = #'bold
    \override Fingering.staff-padding = #1.15
    \override Fingering.padding = #0.65
    \override TextScript.font-size = #-0.5
    \override TextScript.padding = #0.65
    \override TextSpanner.bound-details.left-broken.text = ##f
    \override TextSpanner.bound-details.right-broken.text = ##f
    \override TextSpanner.bound-details.left.stencil-align-dir-y = #CENTER
  }
}

% Bowing examples: smaller staff, no bar numbers.
bowingLayout = \layout {
  #(layout-set-staff-size solo-pattern-size)
  \context { \Score \omit BarNumber }
}
