\version "2.24.4"

\header {
  title = \markup \override #'(font-name . "Noto Serif CJK SC Bold") \fontsize #3 "夜蝶"
  subtitle = "SNH48"
  composer = \markup \override #'(font-name . "Noto Serif CJK SC") "作曲　宫岛律子"
  tagline = ##f
}

#(set-global-staff-size 17)
\paper {
  #(set-paper-size "a4")
  top-margin = 13\mm
  bottom-margin = 13\mm
  left-margin = 14\mm
  right-margin = 14\mm
  ragged-last-bottom = ##f
  system-system-spacing.basic-distance = #16
  score-system-spacing.basic-distance = #16
  markup-system-spacing.padding = #3
}

crescWedge = \<

meter = { \numericTimeSignature \time 4/4 \key a \minor }

sectionMark =
#(define-music-function (label) (string?)
  #{
    \mark \markup \override #'(font-name . "Noto Sans CJK SC Bold")
      \fontsize #-1.5 \box \pad-markup #0.4 #label
  #})

global = {
  \tempo 4 = 120
  \sectionMark "前奏" s1*9
  \sectionMark "A  主歌一" s1*8
  \sectionMark "B  预副歌一" s1*9
  \sectionMark "C  副歌一 · 上" s1*8
  \sectionMark "D  副歌一 · 下" s1*10
  \sectionMark "E  间奏一" s1*5
  \sectionMark "F  主歌二" s1*8
  \sectionMark "G  预副歌二" s1*9
  \sectionMark "H  副歌二 · 上" s1*8
  \sectionMark "J  副歌二 · 下" s1*10
  \sectionMark "K  间奏二" s1*8
  \sectionMark "L  末段副歌 · 弱" s1*8
  \sectionMark "M  末段副歌 · 强" s1*10
  \sectionMark "N  尾奏" s1*6
  \bar "|."
}

% Harmony follows the piano bass. The chord staff is omitted from MIDI.
harmonies = \chordmode {
  % 1–9  前奏
  e1:7.9- | a1:m | a1:m | a1:m | a1:m |
  a1:m | a1:m | f1 | e1:7.9- |
  % 10–17  A  主歌一
  a1:1.3-.5.9 | a1:1.3-.5.9 | f2 g2:7 | c2 e2 | a1:1.3-.5.9 |
  a1:1.3-.5.9 | f2 g2 | a1:m |
  % 18–26  B  预副歌一
  g1:7 | c1:1.3.5.9 | a1:7 | d1:1.3-.5.9 | g2:7 c2 |
  a2:7 d2:m | b1:7 | e2 e2:sus4 | e1 |
  % 27–34  C  副歌一 · 上
  a1:7 | d1:m | g1:7 | c1 | d1:m6 |
  a1:1.3-.5.9 | b1:7 | e1 |
  % 35–44  D  副歌一 · 下
  a1:7 | d1:m | g1:7 | c1 | d1:m6 |
  a1:1.3-.5.9 | b1:7 | e1 | f1 | g2 e2 |
  % 45–49  E  间奏一
  a1:m | a1:m | f1 | e1 | e1 |
  % 50–57  F  主歌二
  a1:1.3-.5.9 | a1:1.3-.5.9 | f2 g2:7 | c2 e2 | a1:1.3-.5.9 |
  a1:1.3-.5.9 | f2 g2 | a1:m |
  % 58–66  G  预副歌二
  g1:7 | c1:1.3.5.9 | a1:7 | d1:1.3-.5.9 | g2:7 c2 |
  a2:7 d2:m | b1:7 | e2 e2:sus4 | e1 |
  % 67–74  H  副歌二 · 上
  a1:7 | d1:m | g1:7 | c1 | d1:m6 |
  a1:1.3-.5.9 | b1:7 | e1 |
  % 75–84  J  副歌二 · 下
  a1:7 | d1:m | g1:7 | c1 | d1:m6 |
  a1:1.3-.5.9 | b1:7 | e1 | f1 | g2 e2 |
  % 85–92  K  间奏二
  a1:m | a1:m | a1:m | a1:m | a1:m |
  a1:m | f1 | e1 |
  % 93–100  L  末段副歌 · 弱
  a1:m7 | d1:1.3-.5.9 | g1:1.3.5.9 | c1:1.3.5.9 | d1:m6 |
  a1:1.3-.5.9 | b1:7 | e1 |
  % 101–110  M  末段副歌 · 强
  a1:7 | d1:m | g1:7 | c1 | d1:m6 |
  a1:1.3-.5.9 | b1:7 | e1 | f1 | g2 e2 |
  % 111–116  N  尾奏
  a1:m | a1:m | f1 | e1 | e1 |
  a1:m |
}

addedNinths = {
  <c e g d'>1-\markup \super "add9"
  <c ees g d'>1-\markup \concat { "m" \super "add9" }
}

chordStaff = \new ChordNames \with {
  chordNameExceptions = #(append (sequential-music-to-chord-exceptions addedNinths #t) ignatzekExceptions)
  \override ChordName.font-size = #-0.5
  \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = #1.35
} \harmonies

scorePages = { s1*30 \pageBreak s1*27 \pageBreak s1*27 \pageBreak s1*32 }
partPages = { s1*57 \pageBreak s1*59 }

violinMusic = {
  % 1–9
  R1 |
  e''4->\mf r8 ees''8-. r8 b'8-. r4 |
  d''4 c''8( b'8) r8 a'4. |
  e''4-> r8 ees''8-. r8 b'8-. r4 |
  d''8( f''8) c'''8( b''8~) b''8 a''8 a''16( b''16 c'''16 d'''16) |
  e'''4->\f r8 ees'''8-. r8 b''8-. r8 b''16( c'''16) |
  d'''4 c'''8( b''8) c'''8( a''8) r8 e''8 |
  f''4 r8 a''8-. r4 c'''4-- |
  \tuplet 3/2 { e'''8\>( f'''8 e'''8) } \tuplet 3/2 { d'''8( c'''8 b''8) } \tuplet 3/2 { a''8( gis''8 f''8) } e''4\! |

  % 10–17
  e''4\mp r8 ees''8 r8 b'8 r8 c''8 |
  d''4 c''8( b'8) c''8( a'8) r8 b'8 |
  c''4 r8 c''8 b'8( c''8 d''8 f''8) |
  e''4 r8 c''16( d''16) e''2 |
  a'4\p r8 e''8-. r4 c''8( b'8) |
  a'4 e''8( d''8) c''4 r8 e'8 |
  f'8( a'8) c''4 g'8( b'8) d''8( b'8) |
  a'8( e''8) c''4 r2 |

  % 18–26
  b'2\mp r8 b'8 g''8( f''8) |
  f''4 e''8( c'''8) d'''4 c'''4 |
  e''2 r8 e''8 a''8( g''8) |
  g''4 f''8( d'''8) e'''4 f'''4 |
  g''4 f''8( d''8) f''8( e''8) r8 e''8 |
  a''4 g''8( e''8) g''8( f''8) r4 |
  dis''4\crescWedge dis''8( b''8~) b''8 a''8 b''8( a''8) |
  gis''2 a''2 |
  b''4->\f r4 c'''4( b''4) |

  % 27–34
  a''4-> e''8( a''8~) a''8 g''8 f''8( e''8) |
  d''8 d''8 f''4 a''4 r8 a''8 |
  g'8 a''8( g''8) a'8 b'8( a'8) g'8( d'8) |
  e''4 f''4 e''2 |
  d'8\mp( f'8 a'8 b'8) d''8\crescWedge( f''8 a''8 b''8) |
  c'8( e'8 a'8 b'8) c''8( e''8 a''8 b''8) |
  fis''4->\f fis''4-> gis''4( a''4) |
  gis''4 a''4 b''2 |

  % 35–44
  a'8\mp( e''8) cis''4 r8 e''8 d''8( cis''8) |
  a'4 d''8( c''8) f''4 e''8( d''8) |
  b'8( d''8) g''4 f''8( d''8) b'4 |
  c''4 d''4 c''8( b'8 a'8 g'8) |
  d'8\mf( f'8 a'8 b'8) d''8\crescWedge( f''8 a''8 b''8) |
  c'8( e'8 a'8 b'8) c''8( e''8 a''8 b''8) |
  fis''4->\f fis''4-> gis''8 a''4 b''8~ |
  b''4 e''4 b''4 c'''4 |
  b''4.\> a''8 r8 c'8 a'8( g'8~) |
  g'4 e'4 d''4( g''4)\! |

  % 45–49
  e''4->\mf r8 ees''8-. r8 b'8-. r4 |
  d''4 c''8( b'8) c''8( a'8) r8 a'16( b'16) |
  c''8\crescWedge b'16( c''16) d''8 c''16( d''16) e''8 ees''16( e''16) a''8 gis''16( a''16) |
  c'''2.\f r8 b''8~ |
  b''2.\> r4\! |

  % 50–57
  a'8\p( e''8) c''4 r8 e''8 c''8( b'8) |
  a'4 e''8( d''8) c''4 r8 e'8 |
  f'8( a'8 c''8 d''8) g'8( b'8 d''8 f''8) |
  e''4 c''4 b'8( gis'8) b'4 |
  e''4\mp r8 ees''8 r8 b'8 r8 c''8 |
  d''4 c''8( b'8) c''8( a'8) r8 b'8 |
  c''4 c''4 b'8( c''8 d''8 b'8~) |
  b'8 a'8 a'4 c'8( e'8 a'8 b'8) |

  % 58–66
  d''2\p r4 b'8( d''8) |
  c''4 g'8( e''8) f''4 e''4 |
  cis''2 b'4( cis''4) |
  d''4 a'8( f''8) g''4 a''4 |
  g''4\mf f''8( d''8) f''8( e''8) r8 e''8 |
  a''4 g''8( e''8) g''8( f''8) r4 |
  dis''4\crescWedge dis''8( b''8~) b''8 a''8 b''8( a''8) |
  gis''2 a''2 |
  b''4->\f r4 c'''4( b''4) |

  % 67–74
  cis''4\mp e''8( cis''8) a'4 b'8( cis''8) |
  d''4 a'8( c''8) f''4 e''8( d''8) |
  g''8\mf( c'''8) b''8( a''8) b''8( a''8) g''8( d''8) |
  e''4 f''4 e''2 |
  d'8( f'8 a'8 b'8) d''8\crescWedge( f''8 a''8 b''8) |
  c'8( e'8 a'8 b'8) c''8( e''8 a''8 b''8) |
  fis''4->\f fis''4-> gis''4( a''4) |
  gis''4 a''4 b''4 r4 |

  % 75–84
  a''4-> e''8( a''8~) a''8 g''8 f''8( e''8) |
  d''8 d''8 f''4 a''4 r8 a''8 |
  g'8 a''8( g''8) a'8 b'8( a'8) g'8( d'8) |
  e''4 f''4 e''2 |
  d'8\mf( f'8 a'8 b'8) d''8\crescWedge( f''8 a''8 b''8) |
  c'8( e'8 a'8 b'8) c''8( e''8 a''8 b''8) |
  fis''4->\f fis''4-> gis''8 a''4 b''8~ |
  b''4 e''4 b''4 c'''4 |
  b''4.\> a''8 r8 c'8 a'8( g'8~) |
  g'4 e'4 d''4( g''4)\! |

  % 85–92
  a'4->\mp r8 e''8-. r8 e''8-. c''4-- |
  a'4 e''8( d''8~) d''8 c''4. |
  a'4-> r8 e''8-. r8 e''8-. a'8( b'8) |
  d''8\mf( f''8) c'''8( b''8~) b''8 a''8 a''16( b''16 c'''16 d'''16) |
  e'''4-> r8 ees'''8-. r8 b''8-. r8 b''16( c'''16) |
  d'''4 c'''8( b''8) c'''8 a''4. |
  a''4-.\crescWedge a''4-. b''4-. c'''4-. |
  e'''4->\f\fermata r4 c'''4\p( b''4) |

  % 93–100
  a''4\p e''8( a''8~) a''8 g''8 f''8( e''8) |
  d''8 d''8 f''4 a''4 r8 a''8 |
  g''8( a''8) g''8( a''8) b''8( a''8) g''8( d''8) |
  e''4 f''4 e''2 |
  d'8( f'8 a'8 b'8) d''8( f''8 a''8 b''8) |
  c'8( e'8 a'8 b'8) c''8( e''8 a''8 b''8) |
  fis''4->\crescWedge fis''4-> gis''4( a''4) |
  gis''4\f a''4 b''4 r4 |

  % 101–110
  a''4-> e''8( a''8~) a''8 g''8 f''8( e''8) |
  d''8 d''8 f''4 a''4 r8 a''8 |
  g''8( c'''8) b''8( a''8) b''8( a''8) g''8( d''8) |
  e''8~ e''8 f''4 e''2 |
  d'8( f'8 a'8 b'8) d''8\crescWedge( f''8 a''8 b''8) |
  c'8( e'8 a'8 b'8) c''8( e''8 a''8 b''8) |
  fis''4->\ff fis''4-> gis''8 a''4 b''8~ |
  b''4 e''4 b''4 c'''4 |
  b''4.\> a''8 r8 c'8 a'8( g'8) |
  r4 e'4 d''4( g''4)\! |

  % 111–116
  e''4->\mf r8 ees''8-. r8 b'8-. r8 b'16( c''16) |
  d''4 c''8( b'8) c''8( a'8) r8 a'16( b'16) |
  c''8\crescWedge b'16( c''16) d''8 c''16( d''16) e''8 ees''16( e''16) a''8 gis''16( a''16) |
  c'''2.\f r8 b''8\>~ |
  b''2 r2\! |
  <c'' e''>1\p\fermata |
}

violaMusic = {
  % 1–9
  r4 r8 e'8\mf f'8( gis'8 b'8 d''8) |
  a4-> r8 e'8-. r8 e'8-. c'4-- |
  a4 e'8( d'8) r8 c'4. |
  a4-> r8 e'8-. r8 e'8-. a8( b8) |
  c'4 r8 d'8~ d'8 c'8 b8( a8) |
  a4->\f r8 e'8-. r8 a8-. r8 e'8-. |
  f'4 e'8( d'8) e'8( c'8) r8 a8 |
  f4 r8 c'8-. r4 a4-- |
  e2\> b4 gis4\! |

  % 10–17
  a8\p( e'8 a'8 b'8~) b'4 e'4 |
  a8( e'8 a'8 b'8~) b'4 e'4 |
  f8( c'8 f'8 g'8) g8( d'8 g'8 b'8) |
  c8( g8 c'8 d'8) e8( b8 e'8 gis'8) |
  e'4\mp r8 ees'8 r8 b8 r8 c'8 |
  d'4 c'8( b8) c'8( a8) r8 b8 |
  c'4 c'4 b8( c'8 d'8 b8~) |
  b8 a8 a4 c'8( e'8 a'8 b'8) |

  % 18–26
  g'8( d'8 b8 d'8) g'4 d'4 |
  c8( g8 c'8 d'8~) d'4 e'4 |
  a8( e'8 a'8 b'8) cis''4 a'4 |
  d8( a8 d'8 e'8~) e'4 f'4 |
  g8( d'8 g'8 b'8) c''8( g'8) r4 |
  a8( e'8 a'8 cis''8) d''8( a'8) r4 |
  b8\crescWedge( dis'8 fis'8 b'8) dis''8( b'8 fis'8 dis'8) |
  e8( b8 e'8 fis'8) gis'8( e'8 b8 gis8) |
  e'4->\f e4-. r4 gis'4 |

  % 27–34
  a8\mf( e'8 a'8 b'8) cis''8( a'8 e'8 cis'8) |
  d8( a8 d'8 f'8) a'8( f'8 d'8 a8) |
  g8( d'8 g'8 b8) f'8( d'8 b8 g8) |
  c8( g8 c'8 e'8) g'8( e'8 c'8 g8) |
  d4\mp a8( b8) d'4\crescWedge f'8( d'8) |
  a4 e'8( f'8) a'4 e'8( c'8) |
  b8\f( dis'8 fis'8 b'8) dis''8( b'8 fis'8 dis'8) |
  e8( b8 e'8 fis'8) gis'4 e4-. |

  % 35–44
  a'4->\f e'8( a'8~) a'8 g'8 f'8( e'8) |
  d'8 d'8 f'4 a'4 r8 a'8 |
  g8 a'8( g'8) a8 b8( a8) g8( d8) |
  e'4 f'4 e'2 |
  d8( a8 f8 a8) f'8\crescWedge( d'8 a8 e8) |
  a8( c'8 e'8 g'8) a'8( e'8 c'8 a8) |
  b8\f( dis'8 fis'8 b'8) dis''8( b'8 fis'8 dis'8) |
  e8( b8 e'8 fis'8) gis'8( e'8 b8 gis8) |
  f8\>( c'8 f'8 g'8) a'8( f'8 c'8 a8) |
  g8( b8 d'8 g'8) e8( b8 e'8 gis'8)\! |

  % 45–49
  a4->\mf r8 e'8-. r8 e'8-. c'4-- |
  a4 e'8( d'8) e'8( c'8) r4 |
  f4\crescWedge r8 c'8-. r4 a4-- |
  r8 e8->\f b4-> e'8-. gis'8-. r4 |
  r8 b8-> e4-> r2 |

  % 50–57
  e'4\mp r8 ees'8 r8 b8 r8 c'8 |
  d'4 c'8( b8) c'8( a8) r8 b8 |
  c'4 r8 c'8 b8( c'8 d'8 g'8) |
  e'4 r8 c'16( d'16) e'2 |
  a8\p( e'8 a'8 b'8~) b'4 e'4 |
  a4 e'8( d'8) c'4 e'4 |
  f8( c'8 f'8 g'8) g8( d'8 g'8 b'8) |
  a8( e'8 a'8 b'8) r2 |

  % 58–66
  b2\mp r8 b8 g'8( f'8) |
  f'4 e'8( c''8) d''4 c''4 |
  e'2 r8 e'8 a'8( g'8) |
  g'4 f'8( d''8) e''4 f''4 |
  d''8\mp( b'8 g'8 b'8) c''8( g'8) r4 |
  a8( e'8 a'8 cis''8) d''8( a'8) r4 |
  b8\crescWedge( dis'8 fis'8 b'8) dis''8( b'8 fis'8 dis'8) |
  e8( b8 e'8 fis'8) gis'8( e'8 b8 gis8) |
  e'4->\f e4-. r4 gis'4 |

  % 67–74
  a'4->\f e'8( a'8~) a'8 g'8 f'8( e'8) |
  d'8 d'8 f'4 a'4 r8 a'8 |
  b'8\mf( d''8) g'8( b'8) d''8( b'8 g'8 d'8) |
  c8( g8 c'8 d'8) e'8( c'8 g8 e8) |
  d4 a4 f'8\crescWedge( d'8 a8 f8) |
  a4 e'4 c''8( a'8 e'8 c'8) |
  b8\f( dis'8 fis'8 b'8) dis''8( b'8 fis'8 dis'8) |
  e8( b8 e'8 fis'8) gis'4 e4-. |

  % 75–84
  a8\mf( e'8 a'8 b'8) cis''8( a'8 e'8 cis'8) |
  d8( a8 d'8 f'8) a'8( f'8 d'8 a8) |
  g8( d'8 g'8 b8) f'8( d'8 b8 g8) |
  c8( g8 c'8 d'8) e'8( c'8 g8 e8) |
  d8( a8 f8 a8) f'8\crescWedge( d'8 a8 e8) |
  a8( c'8 e'8 g'8) a'8( e'8 c'8 a8) |
  b8\f( dis'8 fis'8 b'8) dis''8( b'8 fis'8 dis'8) |
  e8( b8 e'8 fis'8) gis'8( e'8 b8 gis8) |
  f8\>( c'8 f'8 g'8) a'8( f'8 c'8 a8) |
  g8( b8 d'8 g'8) e8( b8 e'8 gis'8)\! |

  % 85–92
  e'4->\mf r8 ees'8-. r8 b8-. r4 |
  d'4 c'8( b8~) b8 a4. |
  e'4-> r8 ees'8-. r8 b8-. r4 |
  c'4 r8 d'8~ d'8 c'8 b8( a8) |
  a4-> r8 e'8-. r8 a8-. r8 e'8-. |
  f'4 e'8( d'8) e'8 c'4. |
  f4-.\crescWedge f4-. f4-. f4-. |
  <b gis'>4->\f\fermata e4-. r2 |

  % 93–100
  a8\pp( e'8 a'8 b'8~) b'4 c''4 |
  d8( a8 d'8 e'8~) e'4 f'4 |
  g8( d'8 g'8 a'8~) a'4 b'4 |
  c'8( g'8 c''8 d''8) r4 c''4 |
  d8( a8 d'8 e'8~) e'4 r4 |
  a8( c'8 e'8 g'8~) g'4 r4 |
  b8\crescWedge( dis'8 fis'8 b'8) dis''8( b'8 fis'8 dis'8) |
  e8\f( b8 e'8 fis'8) gis'4 e4-. |

  % 101–110
  a8( e'8 a'8 b'8) cis''8( a'8 e'8 cis'8) |
  d8( a8 d'8 f'8) a'8( f'8 d'8 a8) |
  g8( d'8 g'8 b'8) d''8( b'8 g'8 d'8) |
  c8( g8 c'8 d'8) e'8( c'8 g8 e8) |
  d8( a8 f8 a8) f'8\crescWedge( d'8 a8 e8) |
  a8( c'8 e'8 g'8) a'8( e'8 c'8 a8) |
  b8\ff( dis'8 fis'8 b'8) dis''8( b'8 fis'8 dis'8) |
  e8( b8 e'8 fis'8) gis'8( e'8 b8 gis8) |
  f8\>( c'8 f'8 g'8) a'8( f'8 c'8 a8) |
  g8( b8 d'8 g'8) e8( b8 e'8 gis'8)\! |

  % 111–116
  a4->\mf r8 e'8-. r8 e'8-. c'4-- |
  a4 e'8( d'8) e'8( c'8) r4 |
  f4\crescWedge r8 c'8-. r4 a4-- |
  r8 e8->\f b4-> e'8-. gis'8-. r4 |
  r8 b8\> e2 r4\! |
  <a e'>1\p\fermata |
}

\layout {
  indent = 0
  \context {
    \Score
    \override RehearsalMark.self-alignment-X = #LEFT
    \override RehearsalMark.padding = #1.2
    \override BarNumber.font-size = #-1
    \override BarNumber.break-visibility = ##(#f #f #t)
  }
}

duo = \new StaffGroup <<
  \new Staff \with {
    instrumentName = "Violino"
    shortInstrumentName = "Vln."
    midiInstrument = "violin"
  } { \clef treble \meter << \global \scorePages \violinMusic >> }
  \new Staff \with {
    instrumentName = "Viola"
    shortInstrumentName = "Vla."
    midiInstrument = "viola"
  } { \clef alto \meter \violaMusic }
>>

\book {
  \bookOutputSuffix "score"
  \header { instrument = "Violino e Viola" }
  \score {
    << \chordStaff \duo >>
    \layout { indent = 17\mm short-indent = 9\mm }
  }
  \score { \duo \midi { } }
}

\book {
  \bookOutputSuffix "violin"
  \header { instrument = "Violino" }
  \score { << \chordStaff \new Staff { \clef treble \meter << \global \partPages \violinMusic >> } >> }
}

\book {
  \bookOutputSuffix "viola"
  \header { instrument = "Viola" }
  \score { << \chordStaff \new Staff { \clef alto \meter << \global \partPages \violaMusic >> } >> }
}
