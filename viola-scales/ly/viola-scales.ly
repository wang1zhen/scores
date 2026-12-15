\version "2.24.4"

% 中提琴三八度大调音阶 · 11 个调、16 组练习，每组两行。
% 同一调的两种练法分别标为 I、II。每组上行、下行各一行。
% 保留小节线，每组末尾用终止线。隐藏小节号和拍号。
\header {
  pdftitle = "Three-octave major scales for viola"
  tagline = ##f
}

#(set-global-staff-size 18)
\paper {
  #(set-paper-size "a4")
  print-page-number = ##f
  top-margin = 11\mm
  bottom-margin = 10\mm
  left-margin = 11\mm
  right-margin = 11\mm
  indent = 0\mm
  short-indent = 0\mm
  ragged-last-bottom = ##f
  ragged-bottom = ##f
  ragged-last = ##f
  system-system-spacing.basic-distance = #10
  system-system-spacing.minimum-distance = #8
  system-system-spacing.padding = #2
}

global = {
  \time 4/4
}

% 缩短同一组上下两行之间的距离，给下一组调名留出空间。
turnLine = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details =
    #'((extra-offset . (0 . -1.75)))
  \break
}

violaMusic = \absolute {
  \global
  \clef alto
  \autoLineBreaksOff
  \autoPageBreaksOff

  % 01 · C major · mm. 1–7
  \key c \major
  \mark \markup \bold \large { "C" "major" }
  c8[( d8 c8 d8]) e8[( f8 g8^4 a8]) |                                                           % 1
  b8[ c'8 d'8^4 e'8] f'8[ g'8 a'8^4 b'8] |                                                      % 2
  c''8[ d''8^1 e''8 f''8] \clef treble g''8^1[ a''8 b''8 c'''8] | \turnLine                     % 3
  c'''8[ b''8 a''8 g''8] \clef alto f''8^3[ e''8 d''8 c''8^2] |                                 % 4
  b'8[ a'8^4 g'8 f'8] e'8[ d'8^4 c'8 b8] |                                                      % 5
  % 照片第 6 小节末音是 G3，照录。
  a8[ g8^4 f8 e8] d8[ e8 d8 g8] |                                                               % 6
  c1 | \bar "|." \break                                                                         % 7

  % 02 · D♭ major · mm. 8–14
  \key des \major
  \mark \markup \bold \large { \concat { "D" \flat } "major" }
  des8[ c8 des8 ees8] f8[ ges8 aes8 bes8] |                                                     % 8
  c'8[ des'8 ees'8 f'8] ges'8[ aes'8 bes'8 c''8] |                                              % 9
  des''8[ ees''8^1 f''8 ges''8] \clef treble aes''8^1[ bes''8 c'''8 des'''8] | \turnLine        % 10
  des'''8[ c'''8 bes''8 aes''8] \clef alto ges''8^3[ f''8 ees''8 des''8^3] |                    % 11
  c''8[ bes'8 aes'8 ges'8] f'8[ ees'8 des'8 c'8] |                                              % 12
  bes8[ aes8 ges8 f8] ees8[ des8 c8 ees8] |                                                     % 13
  des1 | \bar "|." \break                                                                       % 14

  % 03 · D major · mm. 15–21
  \key d \major
  \mark \markup \bold \large { "D" "major" }
  d8^1[ e8 d8 e8] fis8[ g8^4 a8 b8] |                                                           % 15
  cis'8[ d'8^4 e'8 fis'8] g'8[ a'8^4 b'8 cis''8] |                                              % 16
  d''8[ e''8^1 fis''8 g''8] \clef treble a''8^1[ b''8 cis'''8 d'''8] | \turnLine                % 17
  d'''8[ cis'''8 b''8 a''8] \clef alto g''8^3[ fis''8 e''8 d''8^3] |                            % 18
  cis''8[ b'8 a'8^4 g'8] fis'8[ e'8 d'8^4 cis'8] |                                              % 19
  b8[ a8 g8^4 fis8] e8[ d8 e8 fis8] |                                                           % 20
  d1 | \bar "|." \break                                                                         % 21

  % 04 · E♭ major · mm. 22–28
  \key ees \major
  \mark \markup \bold \large { \concat { "E" \flat } "major  ·  I" }
  ees8^2[ d8 ees8 f8] g8^4[ aes8 bes8 c'8] |                                                    % 22
  d'8^4[ ees'8 f'8 g'8^1] aes'8[ bes'8 c''8 d''8] |                                             % 23
  ees''8[ f''8^1 g''8 aes''8^1] \clef treble bes''8[ c'''8 d'''8 ees'''8^4] | \turnLine         % 24
  ees'''8[ d'''8^4 c'''8 bes''8] \clef alto aes''8[ g''8^3 f''8 ees''8] |                       % 25
  d''8^3[ c''8 bes'8 aes'8] g'8[ f'8 ees'8 d'8^4] |                                             % 26
  c'8[ bes8 aes8 g8^4] f8[ ees8 d8 f8] |                                                        % 27
  ees1 | \bar "|." \break                                                                       % 28

  % 05 · E♭ major · mm. 29–35
  \mark \markup \bold \large { \concat { "E" \flat } "major  ·  II" }
  ees8^1[ f8 ees8 f8] g8[ aes8 bes8 c'8] |                                                      % 29
  d'8[ ees'8 f'8 g'8] aes'8[ bes'8 c''8 d''8] |                                                 % 30
  ees''8[ f''8^1 g''8 aes''8] \clef treble bes''8^1[ c'''8 d'''8 ees'''8] | \turnLine           % 31
  ees'''8[ d'''8 c'''8 bes''8] \clef alto aes''8^3[ g''8 f''8 ees''8^3] |                       % 32
  d''8[ c''8 bes'8 aes'8] g'8[ f'8 ees'8 d'8] |                                                 % 33
  % 照片有涂改，末两音按手写指法 2、3 和同型练习读作 F3、G3。
  c'8[ bes8 aes8 g8] f8[ ees8 f8^2 g8^3] |                                                      % 34
  ees1 | \bar "|." \pageBreak                                                                   % 35

  % 06 · E major · mm. 36–42
  \key e \major
  \mark \markup \bold \large { "E" "major  ·  I" }
  e8^2[ dis8 e8 fis8] gis8^4[ a8 b8 cis'8] |                                                    % 36
  dis'8^4[ e'8 fis'8 gis'8^1] a'8[ b'8 cis''8 dis''8] |                                         % 37
  e''8[ fis''8^1 gis''8 a''8^1] \clef treble b''8[ cis'''8 dis'''8 e'''8^4] | \turnLine         % 38
  e'''8[ dis'''8^4 cis'''8 b''8] \clef alto a''8[ gis''8^3 fis''8 e''8] |                       % 39
  dis''8^3[ cis''8 b'8 a'8^4] gis'8[ fis'8 e'8 dis'8^4] |                                       % 40
  cis'8[ b8 a8 gis8^4] fis8[ e8 dis8 fis8] |                                                    % 41
  e1 | \bar "|." \break                                                                         % 42

  % 07 · E major · mm. 43–49
  \mark \markup \bold \large { "E" "major  ·  II" }
  e8^1[ fis8 e8 fis8] gis8[ a8 b8 cis'8] |                                                      % 43
  dis'8[ e'8 fis'8 gis'8] a'8[ b'8 cis''8 dis''8] |                                             % 44
  e''8[ fis''8^1 gis''8 a''8] \clef treble b''8^1[ cis'''8 dis'''8 e'''8] | \turnLine           % 45
  e'''8[ dis'''8 cis'''8 b''8] \clef alto a''8^3[ gis''8 fis''8 e''8^3] |                       % 46
  dis''8[ cis''8 b'8 a'8] gis'8[ fis'8 e'8 dis'8] |                                             % 47
  cis'8[ b8 a8 gis8] fis8[ e8 fis8 gis8] |                                                      % 48
  e1 | \bar "|." \break                                                                         % 49

  % 08 · F major · mm. 50–56
  \key f \major
  \mark \markup \bold \large { "F" "major  ·  I" }
  f8^2[ e8 f8 g8] a8[ bes8 c'8 d'8] |                                                           % 50
  e'8[ f'8 g'8 a'8^1] bes'8[ c''8 d''8 e''8] |                                                  % 51
  f''8[ g''8^1 a''8 bes''8^1] \clef treble c'''8[ d'''8 e'''8 f'''8^4] | \turnLine              % 52
  f'''8[ e'''8^4 d'''8 c'''8] \clef alto bes''8[ a''8^3 g''8 f''8] |                            % 53
  e''8^3[ d''8 c''8 bes'8] a'8[ g'8 f'8 e'8] |                                                  % 54
  d'8[ c'8 bes8 a8] g8[ f8 e8 g8] |                                                             % 55
  f1 | \bar "|." \break                                                                         % 56

  % 09 · F major · mm. 57–63
  \mark \markup \bold \large { "F" "major  ·  II" }
  f8^1[ g8 f8 g8] a8[ bes8 c'8 d'8] |                                                           % 57
  e'8[ f'8 g'8 a'8] bes'8[ c''8 d''8 e''8] |                                                    % 58
  f''8[ g''8^1 a''8 bes''8] \clef treble c'''8^1[ d'''8 e'''8 f'''8] | \turnLine                % 59
  f'''8[ e'''8 d'''8 c'''8] \clef alto bes''8^3[ a''8 g''8 f''8^3] |                            % 60
  e''8[ d''8 c''8 bes'8] a'8[ g'8 f'8 e'8] |                                                    % 61
  d'8[ c'8 bes8 a8] g8[ f8 g8 a8] |                                                             % 62
  f1 | \bar "|." \break                                                                         % 63

  % 10 · F♯ major · mm. 64–70
  \key fis \major
  \mark \markup \bold \large { \concat { "F" \raise #0.6 \smaller \sharp } "major  ·  I" }
  fis8^2[ eis8 fis8 gis8] ais8[ b8 cis'8 dis'8] |                                               % 64
  eis'8[ fis'8 gis'8 ais'8^1] b'8[ cis''8 dis''8 eis''8] |                                      % 65
  fis''8[ gis''8^1 ais''8 b''8^1] \clef treble cis'''8[ dis'''8 eis'''8 fis'''8^4] | \turnLine  % 66
  fis'''8[ eis'''8^4 dis'''8 cis'''8] \clef alto b''8[ ais''8^3 gis''8 fis''8] |                % 67
  eis''8^3[ dis''8 cis''8 b'8] ais'8[ gis'8 fis'8 eis'8] |                                      % 68
  dis'8[ cis'8 b8 ais8] gis8[ fis8 eis8 gis8] |                                                 % 69
  fis1 | \bar "|." \break                                                                       % 70

  % 11 · F♯ major · mm. 71–77
  \mark \markup \bold \large { \concat { "F" \raise #0.6 \smaller \sharp } "major  ·  II" }
  fis8^1[ gis8 fis8 gis8] ais8[ b8 cis'8 dis'8] |                                               % 71
  eis'8[ fis'8 gis'8 ais'8] b'8[ cis''8 dis''8 eis''8] |                                        % 72
  fis''8[ gis''8^1 ais''8 b''8] \clef treble cis'''8^1[ dis'''8 eis'''8 fis'''8] | \turnLine    % 73
  fis'''8[ eis'''8 dis'''8 cis'''8] \clef alto b''8^3[ ais''8 gis''8 fis''8^3] |                % 74
  eis''8[ dis''8 cis''8 b'8] ais'8[ gis'8 fis'8 eis'8] |                                        % 75
  dis'8[ cis'8 b8 ais8] gis8[ fis8 gis8 ais8] |                                                 % 76
  fis1 | \bar "|." \pageBreak                                                                   % 77

  % 12 · G major · mm. 78–84
  \key g \major
  \mark \markup \bold \large { "G" "major  ·  I" }
  g8^2[ fis8 g8 a8] b8[ c'8 d'8 e'8] |                                                          % 78
  fis'8[ g'8 a'8 b'8^1] c''8[ d''8 e''8 fis''8] |                                               % 79
  g''8[ a''8^1 b''8 c'''8^1] \clef treble d'''8[ e'''8 fis'''8 g'''8^4] | \turnLine             % 80
  g'''8[ fis'''8^4 e'''8 d'''8] \clef alto c'''8[ b''8^3 a''8 g''8] |                           % 81
  fis''8^3[ e''8 d''8 c''8] b'8[ a'8 g'8 fis'8] |                                               % 82
  e'8[ d'8 c'8 b8] a8[ g8 fis8 a8] |                                                            % 83
  g1 | \bar "|." \break                                                                         % 84

  % 13 · G major · mm. 85–91
  \mark \markup \bold \large { "G" "major  ·  II" }
  g8^0[ a8 g8 a8] b8[ c'8 d'8^4 e'8] |                                                          % 85
  fis'8[ g'8 a'8^1 b'8] c''8[ d''8 e''8 fis''8] |                                               % 86
  g''8[ a''8^1 b''8 c'''8] \clef treble d'''8^1[ e'''8 fis'''8 g'''8] | \turnLine               % 87
  g'''8[ fis'''8 e'''8 d'''8] \clef alto c'''8^3[ b''8 a''8 g''8^3] |                           % 88
  fis''8[ e''8 d''8^3 c''8] b'8[ a'8^4 g'8 fis'8] |                                             % 89
  e'8[ d'8^4 c'8 b8] a8[ g8 a8 b8] |                                                            % 90
  g1 | \bar "|." \break                                                                         % 91

  % 14 · A♭ major · mm. 92–98
  \key aes \major
  \mark \markup \bold \large { \concat { "A" \flat } "major" }
  aes8^1[ g8 aes8 bes8] c'8^1[ des'8 ees'8 f'8] |                                               % 92
  g'8[ aes'8 bes'8^1 c''8] des''8[ ees''8 f''8 g''8] |                                          % 93
  aes''8[ bes''8^1 c'''8 des'''8] \clef treble ees'''8^1[ f'''8 g'''8 aes'''8] | \turnLine      % 94
  aes'''8[ g'''8 f'''8 ees'''8] \clef alto des'''8^3[ c'''8 bes''8 aes''8^3] |                  % 95
  g''8[ f''8 ees''8^4 des''8] c''8[ bes'8 aes'8 g'8] |                                          % 96
  f'8[ ees'8 des'8 c'8] bes8[ aes8 g8 bes8] |                                                   % 97
  aes1 | \bar "|." \break                                                                       % 98

  % 15 · A major · mm. 99–105
  \key a \major
  \mark \markup \bold \large { "A" "major" }
  a8^1[ b8 a8 b8] cis'8^1[ d'8 e'8 fis'8] |                                                     % 99
  gis'8[ a'8 b'8^1 cis''8] d''8[ e''8 fis''8 gis''8] |                                          % 100
  a''8[ b''8^1 cis'''8 d'''8] \clef treble e'''8^1[ fis'''8 gis'''8 a'''8] | \turnLine          % 101
  a'''8[ gis'''8 fis'''8 e'''8] \clef alto d'''8^3[ cis'''8 b''8 a''8^3] |                      % 102
  gis''8[ fis''8 e''8^4 d''8] cis''8[ b'8 a'8^4 gis'8] |                                        % 103
  fis'8[ e'8 d'8^4 cis'8] b8[ a8 b8 cis'8] |                                                    % 104
  a1 | \bar "|." \break                                                                         % 105

  % 16 · B♭ major · mm. 106–112
  \key bes \major
  \mark \markup \bold \large { \concat { "B" \flat } "major" }
  bes8^2[ a8 bes8 c'8] d'8^1[ ees'8 f'8 g'8] |                                                  % 106
  a'8[ bes'8 c''8^1 d''8] ees''8[ f''8 g''8 a''8] |                                             % 107
  bes''8[ c'''8^1 d'''8 ees'''8] \clef treble f'''8^1[ g'''8 a'''8 bes'''8] | \turnLine         % 108
  bes'''8[ a'''8 g'''8 f'''8] \clef alto ees'''8^3[ d'''8 c'''8 bes''8^3] |                     % 109
  a''8[ g''8 f''8^3 ees''8] d''8^4[ c''8 bes'8 a'8] |                                           % 110
  g'8[ f'8^2 ees'8 d'8^4] c'8[ bes8 a8 c'8] |                                                   % 111
  bes1 | \bar "|."                                                                              % 112
}

\score {
  \new Staff \with {
    printKeyCancellation = ##f
    midiInstrument = "viola"
  } \violaMusic
  \layout {
    \context {
      \Score
      \omit BarNumber
      \override RehearsalMark.break-align-symbols = #'(left-edge)
      \override RehearsalMark.self-alignment-X = #LEFT
      \override RehearsalMark.padding = #2.6
      \override RehearsalMark.Y-extent = #'(-0.5 . 6)
      \override Fingering.font-size = #-4
    }
    \context {
      \Staff
      \omit TimeSignature
      explicitKeySignatureVisibility = #begin-of-line-visible
    }
  }
  \midi { }
}
