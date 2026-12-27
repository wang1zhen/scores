"""Violin / viola / piano music, one string per phrase.

LilyPond-like absolute pitches.  Marks follow the note without spaces between
backslash words: ~ ( ) -. -> -- \\mf \\< \\> \\! \\fermata \\arp \\trem @text_with_underscores
A closing \\! ends the hairpin after its note.  [3:2 ... ] is unused here.
"""

VIOLIN = [
(1, "R*8"),
(9, "R*4"),
(13, r"fis''2.\pp@flautando( | e''2. | d''2.) | cis''4\<( ais'2)\! |"),
# B: theme
(17, r"b'2\mf@espressivo( fis''4) | cis''4.( d''8 cis'' a') | b'4.\<( cis''8 d'' e'')\! | a''8( b'' a''2) |"),
(21, r"b'2( fis''4) | a''4( cis'' a') | b'4.( a'8 cis''4) | b'2.~\> | b'2.\! | r4 fis''4\mf\<( a''4)\! |"),
# C: chorus 1
(27, r"b''2\f( a''8 b'') | a''2( e''4) | fis''4( a'' cis'') | d''2( d''8 e'') |"),
(31, r"fis''2( e''8 fis'') | e''2( d''8 e'') | fis''4\<( g'' a'') | ais''4( b'' cis''')\! |"),
# D: descant over viola melody, then the line itself
(35, r"d''8\mf( g'' fis''4 d'') | e''4( d'' cis'') | a'4\<( e'' a'')\! | d'''4\f( e''' fis''') |"),
(39, r"fis'''2( e'''8 d''') | cis'''2( a''8 cis''') | d'''2( cis'''8 b'') | ais''4( b'' cis''') |"),
(43, r"fis'''2( e'''8 d''') | cis'''4\>( a'' fis'') | b''2.~ | b''2.\!\fermata |"),
# E
(47, r"b'2.\pp\<( | cis''2. | d''2.~ | d''2.~ | d''2\!) r4 |"),
(52, "R*8"),
# G: the theme in fragments
(60, r"R*2"),
(62, r"cis''4.\p( d''8 cis'' a'~ | a'2.) | b'2.~ | b'2. | a''8\mp\<( b'' a''2~ | a''2.)\! |"),
# H: pizzicato
(68, r"r2 <fis' d''>8\mp@pizz. b' | e''8 r r4 <cis' a'>8 <cis'' e''> | fis''8 r r4 b'8 d'' | r2 <e' cis''>8 <a' cis''> |"),
(72, r"<cis'' fis''>8 r r4 <fis' d''>8 b' | e''8 r r4 <cis' a'>8 <a' cis''> | e''8 r r4 <d' b'>8 b' | r4 fis''4\mf\<@arco( cis''4)\! |"),
# J: theme
(76, r"b'2\f( fis''4) | cis''4.( d''8 cis'' a') | b'4.\<( cis''8 d'' e'')\! | a''8( b'' a''2) |"),
(80, r"b'2( fis''4) | a''4( cis'' a') | b'4.( a'8 cis''4) | b'2.~\> | b'4\! r2 | R*1"),
(86, r"r4 fis''4->\f\<( a''4->)\! |"),
# K: chorus 2
(87, r"b''2\ff( a''8 b'') | a''2( e''4) | fis''4( a'' cis'') | d''2( d''8 e'') |"),
(91, r"fis''4.( fis''8 e'' fis'') | e''2( d''8 e'') | fis''4\<( g'' a'') | ais''4( b'' cis''')\! |"),
# L
(95, r"b''2\ff( a''8 b'') | a''2( e''4) | fis''4\<( a'' cis''')\! | d'''4--( e'''-- fis'''--) |"),
(99, r"fis'''2( e'''8 d''') | cis'''2( a''8 cis''') | d'''2( cis'''8 b'') | ais''4\<( b'' cis''')\! |"),
(103, r"fis'''2( e'''8 d''') | cis'''4\>( a'' fis'') | b''2.~ | b''2.\! |"),
# M
(107, r"b'2.\p\<( | cis''2.)\! | d''4\mp( d'''\> cis''' | a'' fis'' e'')\! | d''2.~\pp\> | d''2.\! |"),
(113, "R*6"),
(119, r"fis''2.~\pp@flautando\> | fis''2.\!\fermata |"),
]

VIOLA = [
(1, "R*8"),
# A: theme, one octave below the piano original
(9, r"b2\mp@cantabile( fis'4) | cis'4.( d'8 cis' a) | b4.\<( cis'8 d' e')\! | a'8( b' a'2) |"),
(13, r"b2( fis'4) | a'4( cis' a) | b2. | e'4\<( fis' cis')\! |"),
# B: counter-melody
(17, r"b8\mp( d' fis'4 d') | e'2( cis'4) | g'4.\<( e'8 fis' g')\! | fis'4( e' d') |"),
(21, r"g8( b d'4 a') | cis'4( e' fis') | fis'2( e'4) | dis'4\>( fis' b' | fis'2.~)\! | fis'4 r2 |"),
# C
(27, r"d'4\mf( g' fis') | e'4( d' cis') | cis'4( e' a') | fis'4( b' a') |"),
(31, r"g'4( d' b) | cis'4( a cis') | d'4\<( e' fis') | fis'4( g' ais')\! |"),
# D: melody
(35, r"b'2\f@cantabile( a'8 b') | a'2( e'4) | fis'4\<( a' cis'')\! | b'4( cis'' d'') |"),
(39, r"d''4( g' b') | fis'4( a' e') | b4( d' g') | cis''4( b' ais') |"),
(43, r"b'4( d'' b') | e'4\>( fis' a') | d'2.~ | d'2.\!\fermata |"),
# E
(47, r"g'2.\pp\<( | a'2. | b'2.~ | b'2.~ | b'2\!) r4 |"),
(52, "R*8"),
# G
(60, r"b2\p@sul_tasto( fis'4~ | fis'2.) | fis'2.~ | fis'2. | b4.\p( cis'8 d' e' | fis'2.) | e'2.~\mp\< | e'2.\! |"),
# H
(68, r"r4 g8\mp@pizz. d' r4 | r4 fis8 r r4 | r4 g8 <d' b'> r4 | r4 fis8 r r4 |"),
(72, r"r4 g8 d' r4 | r4 fis8 r r4 | r4 g8 r r4 | r8 <d' b'>\< <d' g'> b'\! r4 |"),
# J
(76, r"r4 d'8\mf@arco( g' a'4) | e'2( fis'4) | d'4.\<( e'8 fis' g')\! | fis'4( e'8 cis' a4) |"),
(80, r"b8( d' fis'4 a') | a4( cis' fis') | d'4.( fis'8 e'4) | d'4\>( b g)\! |"),
(84, r"d'2.\trem\p\< | fis'2.\trem | b'4\! fis'4->\f\<( a'4->)\! |"),
# K: running counterpoint
(87, r"g8\f( d' b' a' g' fis') | fis8( cis' fis' a' fis' cis') | a8( e' a' cis'' a' e') | b8( fis' b' a' fis' d') |"),
(91, r"e8( b d' g' b' g') | fis8( cis' e' a' cis'' a') | \treble d''4\<( e'' fis'') | cis''4( d'' e'')\! |"),
# L: sixths with the violin
(95, r"d''2\ff( cis''8 d'') | cis''2. | a'4\<( cis'' e'')\! | fis''4--( g''-- a''--) |"),
(99, r"d''2( g''8 fis'') | e''2( cis''8 e'') | fis''2( e''8 d'') | cis''4\<( d'' e'')\! |"),
(103, r"d''2( g''8 fis'') | e''4\>( cis'' a') | \alto d''4( b' a' | fis'2.)\! |"),
# M
(107, r"r8 b\p( d'2) | r8 cis'8( e'2) | r4 fis''4\mp\>( cis'' | cis'' a' g')\! | fis'2.~\pp\> | fis'2.\! |"),
(113, "R*6"),
(119, r"b2.~\pp\> | b2.\!\fermata |"),
]

OST = "fis'''8( b'' d''' b'' d''' b'') | "
OST2 = "d'''8( b'' e''' b'' d''' b'') | "
OST3 = "e'''8( b'' a''' b'' e''' b'') | "
FOUR = OST + OST2

RIGHT = [
(1, r"<a' b' d'' fis''>4~\mp@con_pedale <a' b' d'' fis'' b''>2.~ | <a' b' d'' fis'' b''>1 | <b' e'' a''>1~ | <b' e'' a''>1 |"),
(5, r"<a' b' d'' fis''>4~ <a' b' d'' fis'' b''>2 d'''4~ | <d''' a'''>1 | <e'' a'' cis'''>8\mf\<( d''' cis''' a'' e'' fis'' a''4~ | a''4\! b' a') |"),
(9, r"r4 <fis' a' d''>2\p | r4 <e' a' cis''>2 | r4 <g' b' d''>2 | r4 <fis' a' cis''>2 |"),
(13, r"r4 <fis' a' d''>2 | r4 <e' a' cis''>2 | r4 <gis' b' d''>2 | r4 <e' ais' cis''>2 |"),
(17, r"<d' fis'>2\mp <fis' a'>4 | <e' a'>2. | <d' g'>2 <d' fis'>4 | <fis' a'>2. |"),
(21, r"<d' fis'>2 <fis' a'>4 | <e' a'>2. | <fis' b'>2. | <fis' b'>2.~ | <fis' b'>2. | r2 fis'8\<( b')\! |"),
(27, r"g'8\mf( d' b'2) | fis'8( e' a'2) | a'8( e' a'2) | r8 b( <e' a'>2) |"),
(31, r"d'8( b <g' b'>2) | r8 cis'8( <e' a'>2) | r8 d'8( <fis' b'>2) | r4 cis'16\<( e' fis' ais' cis'' e'' fis'' ais'')\! |"),
(35, r"g'8\mf( d' <fis' b'>2) | fis'8( e' a'2) | a'8( e' <a' cis''>2) | d'8( fis' <b' d''>2) |"),
(39, r"r8 b( <d' g' b'>2) | r8 cis'( fis' a'4.) | r8 d'( fis' <b' d''>4.) | r8 cis'( e' fis' <ais' cis''>4) |"),
(43, r"r8 d'( <fis' b'>2) | r8 cis'\>( e' <a' cis''> <cis'' e''>4)\! | r4 r8 a'\mp( fis' d') | R*1"),
(47, r"r8 b'\mp\<( d''2) | r8 cis''( e''2)\! | r8 d''( fis''2~ | fis''2.~ | fis''2.) |"),
(52, OST.replace("(", r"\mp(",1) + OST2 + FOUR + FOUR + OST + OST3),
(60, FOUR*3 + OST + OST3),
(68, r"b''2\mf( fis'''4) | cis'''4.( d'''8 cis''' a'') | b''4.\<( cis'''8 d''' e''')\! | a'''8( b''' a'''2) |"),
(72, r"b''2( fis'''4) | a'''4( cis''' a'') | b''2.~ | b''4 fis'''4\<( cis''')\! |"),
(76, OST.replace("(", r"\mp(",1) + "cis'''8( a'' b'' a'' cis''' a'') | " + OST + "fis''8( a'' fis'' a'' cis''' a'') | "),
(80, OST + "fis''8( a'' fis'' a'' cis''' a'') | " + FOUR),
(84, r"<b d' fis' a'>4->\f <a' b' fis''>4 <b' d'' a''>4 | r4 d'16\mp\<( fis' a' b' d'' fis'' a'' b''\!) | d'''16\f\>( b'' a'' fis'' d'' b' a' fis')\! r4 |"),
(87, r"r8 d'\f( <fis' b'> d''4.) | r8 e'( <a' e''>4 cis'') | r8 e'( <b' cis''> cis''4.) | r8 d'( e' a' d'' a') |"),
(91, r"r8 b( <d' g' b'> d'' b'4) | r8 cis'( <e' a' cis''> e''4.) | r8 d'( <fis' b' d''>2) | r4 cis'16\<( e' fis' ais' cis'' e'' fis'' ais'')\! |"),
(95, r"r8 d'\f( fis' <a' d''> b' fis') | r8 cis'( e' <fis' a'> cis'' a') | r8 e'( a' <cis'' e''> cis'' a') | r8 fis'( a' <d'' fis''> d'' a') |"),
(99, r"r8 b( d' <g' b'> d'' b') | r8 cis'( e' <a' cis''> e'' a') | r8 d'( fis' <b' d''> fis'' b') | r8 cis'( e' <ais' cis''> fis'' ais') |"),
(103, r"r8 d'( fis' <b' d''> fis'' d'') | r8 cis'\>( e' <a' cis''> e''4)\! | r4 r8 a'\mp( fis' d') | R*1"),
(107, r"<d' fis' b'>2.\arp\p | <e' a' cis''>2.\arp | <d' fis' b'>2.~\arp | <d' fis' b'>2. | <d' fis' b'>2.~\pp\arp | <d' fis' b'>2. |"),
(113, r"\va fis'''4.\mf@dolce( fis'''8 e''' fis''') | a'''4( cis''' a'') | fis'''4.( fis'''8 e''' b''') | cis''''8( d'''' cis'''' a''' e'''4) |"),
(117, r"<b'' fis'''>2( e'''8 d''' | cis'''4\> a'' fis''\!\fermata) \loco | <cis'' dis'' fis'' b''>2.~\p\arp | <cis'' dis'' fis'' b''>2.\fermata |"),
]

def stride(b, c): return f"{b}4( {c}2) | "
G, F, A, B, E = [stride(*x) for x in (("g,","<d b>"),("fis,","<cis a>"),("a,","<e cis'>"),("b,","<fis d'>"),("e,","<b, g>"))]
GG, FF, AA, BB, EE = [stride(*x) for x in (("<g,, g,>","<d b>"),("<fis,, fis,>","<cis a>"),("<a,, a,>","<e cis'>"),("<b,, b,>","<fis d'>"),("<e,, e,>","<b, g>"))]
gw, fw, dw = "g,8( d g b4.) | ", "fis,8( cis fis a4.) | ", "d,8( b, d fis4.) | "
RUN = r"fis,16( cis fis ais) r2 | "
O1, O2, O3 = "fis''8( b' d'' b' d'' b') | ", "fis'8( a' fis' a' cis'' a') | ", "d''8( b' e'' b' d'' b') | "

LEFT = [
(1, "g,1~ | g,1 | fis,1~ | fis,1 | g,1~ | g,1 | <b, fis b>1 | R*1"),
(9, "<g, d>2. | <fis, cis>2. | <e, b,>2. | <d, a,>2. | <g, d>2. | <fis, cis>2. | <e, b,>2. | <fis, cis>2. |"),
(17, "g,8( d g d'4.) | fis,8( cis fis a4.) | e,8( b, e b4.) | d,8( d fis a4.) | g,8( d g d'4.) | fis,8( cis fis a4.) |"),
(23, "b,8( fis b e'4.) | b,8( fis b dis'4.~ | dis'2.) | b,8( fis b dis') r4 |"),
(27, G+F+A+B+E+F+G+RUN),
(35, gw+fw+"a,8( e a cis'4.) | b,8( fis b d'4.) | "),
(39, "<e, e>2. | <fis, fis>2. | <g, g>2. | <fis, fis>2. | <g, g>2. | <fis, fis>2. | b,8( fis b2~ | b2.)\\fermata |"),
(47, "<g d' fis'>2.\\arp | <fis cis' e'>2.\\arp | <b, fis b d'>2.~\\arp | <b, fis b d'>2.~ | <b, fis b d'>2. |"),
(52, "g2.~ | g2. | fis2.~ | fis2. | "*2),
(60, "<g, d b>2.~\\arp | <g, d b>2. | <fis, cis a>2.~\\arp | <fis, cis a>2. | <g, d b>2.~\\arp | <g, d b>2. | <fis, e a>2.~\\arp | <fis, e a>2. |"),
(68, "\\treble "+O1+"e''8( a' b' a' cis'' a') | "+O1+O2+O1+"e''8( a' cis'' a' e'' a') | "+O1+O3),
(76, "\\bass "+gw+fw+dw+fw+dw+fw+gw+gw),
(84, "<g, d>2.-> | g,16( d g b) r2 | <g, d>2-> d'16( b a fis) |"),
(87, GG+FF+AA+BB+EE+FF+GG+RUN),
(95, GG+FF+AA+BB+EE+FF+GG+FF.replace("a>","ais>")+GG+FF),
(105, "b,8( fis b2~ | b2.) |"),
(107, "<g, g>2.\\arp | <fis, fis>2.\\arp | <b, fis>2.~\\arp | <b, fis>2. | <b, fis>2.~\\arp | <b, fis>2. |"),
(113, "\\treble <g' d''>2. | <fis' cis''>2. | <g' d''>2. | <fis' e''>2. | <g' d''>2. | <fis' cis''>2.\\fermata | b'2.~\\arp | b'2.\\fermata |"),
]

# System and page starts (bar numbers).
SCORE_PAGES = (27, 43, 60, 76, 91, 107)
SCORE_BREAKS = (9, 17, 22, 31, 35, 39, 47, 52, 56, 64, 68, 72, 80, 84, 87, 95, 99, 103, 113, 117)
_PART = (9, 17, 22, 27, 31, 35, 39, 43, 52, 68, 72, 76, 80, 87, 91, 95, 99, 103, 107, 113)
PART_PAGES = {"Violin": (60,), "Viola": (60,)}
PART_BREAKS = {"Violin": _PART, "Viola": _PART}
