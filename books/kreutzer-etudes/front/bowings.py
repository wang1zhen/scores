"""Superimpose the two numbered bowings on each example (original pp. 6–8)."""


# A note keeps only one sign of a kind, so the lower side uses its own set.
LOWER = {'-': r'\lowerTenuto', '.': r'\lowerStaccato', '>': r'\lowerAccent',
         r'\upbow': r'\lowerUpbow', r'\downbow': r'\lowerDownbow'}


def label(text, sign='^'):
    return sign + r'''\markup \override #'(font-name . "Noto Serif CJK SC") \small "''' + text + '"'


def alternatives(notes, upper, lower, beams=(), number=None, single=False, texts=()):
    """Each side has (slur ranges, articulation positions). Positions start at 1.

    A slur that ends one past the last note runs on to the bar line; two more
    numbers fix the heights of its ends. Texts are (position, sign, words)."""
    events = notes.split()
    tail = None
    for side, sign, (slurs, marks) in [(1, '^', upper), (2, '_', lower)]:
        if number and (side == 1 or not single):
            events[0] += sign + rf'\markup \tiny \circle "{number+side-1}"'
        for start, end, *places in slurs:
            tweak = r"\tweak positions #'(%s . %s) " % tuple(places) if places else ''
            events[start-1] += rf'\={side}{sign}{tweak}('
            if end > len(events):
                last = events[-1].split("'")[0] + "'"
                tail = rf' {{ \stemDown \hideNotes s16 {last}16\={side}) \unHideNotes \stemNeutral }}'
            else:
                events[end-1] += rf'\={side})'
        for symbol, positions in marks.items():
            for i in positions:
                events[i-1] += sign + (LOWER[symbol] if side == 2 else symbol)
    for a, b in beams:
        events[a-1] += '['
        events[b-1] += ']'
    for i, sign, words in texts:
        events[i-1] += label(words, sign)
    if tail:
        events[-1] = r'\afterGrace ' + events[-1] + tail
    return ' '.join(events)


def bows():
    bar = r' \bar "||" '
    omit = r'\omit Staff.TimeSignature \key c \major '
    motif = "c''16 e'' g'' f'' e'' f'' d'' e''"
    empty = ([], {})
    def pair(top, bottom, *texts):
        return alternatives(motif, top, bottom, [(1, 4), (5, 8)], texts=texts)
    yield 'parts', omit + bar.join([
        pair(empty, empty, (1, '^', '上半弓、下半弓'), (1, '_', '中弓、全弓')),
        ' '.join(pair(([(3, 8)], {'-':[1, 2]}), ([(1, 6)], {'-':[7, 8]}),
            (1, '^', first), (3, '^', '全弓'), (1, '_', '全弓'), (7, '_', last))
            for first, last in [('下半弓', '上半弓'), ('上半弓', '下半弓')])]) + bar
    yield 'tip', omit + pair(([(1, 7)], {r'\downbow':[1], r'\upbow':[8], '-':[8]}),
        ([(2, 7)], {r'\downbow':[1, 8], '-':[1, 8]}), (1, '_', '弓尖')) + ' ' + pair(
        ([(2, 8)], {r'\downbow':[1], r'\upbow':[2], '-':[1]}),
        ([(2, 7)], {r'\upbow':[1, 8], '-':[1]})) + bar + pair(
        ([], {r'\downbow':range(1, 9), '-':range(1, 9)}),
        ([], {r'\downbow':range(1, 9), '.':range(1, 9)}), (1, '^', '弓根')) + bar
    def mixed(a, b, c, d):
        return pair((a, {'-':b}), (c, {'-':d}))
    yield 'mix', omit + bar.join([
        mixed([(1,2),(5,6)], [3,4,7,8], [(3,4),(7,8)], [1,2,5,6]),
        mixed([(1,3),(5,7)], [4,8], [(2,4),(6,8)], [1,5]),
        mixed([(2,3),(6,7)], [1,4,5,8], [(2,3),(4,5,-3.7,-3.4),(6,7),(8,9,-3.5,-3.5)], [1])]) + bar
    yield 'mixb', omit + bar.join([
        mixed([(1,3)], [4,5,6,7,8], [(3,5,-3.9,-3.4)], [1,2,6,7,8]),
        mixed([(1,3),(6,8)], [4,5], [(2,4),(5,7)], [1,8]),
        mixed([(2,3),(4,5)], [1,6,7,8], [], [])]) + bar
    key = r'\omit Staff.TimeSignature \key d \major '
    def cross(n, notes, a, b, beams):
        return alternatives(notes, (a,{'.':range(1,len(notes.split())+1)}),
                            (b,{'.':range(1,len(notes.split())+1)}), beams, n)
    yield 'cross', key + alternatives("d'8 d'' fis' fis'' a' a'' g' g''",
        ([], {'.':[5,6,7,8]}), ([(2,3),(4,5),(6,7),(8,9)], {'.':range(1,9),'>':[3,7]}),
        [(1,4),(5,8)], 1) + bar + cross(3,"d''8 d' fis'' fis' a'' a' g'' g'",
        [(1,2),(3,4),(5,6),(7,8)],[(1,2),(5,6)],[(1,4),(5,8)]) + bar
    yield 'crossb', key + bar.join([
        cross(5,"d'8 d'' fis' fis'' a' a'' g' g''",[(1,2),(3,4),(5,6),(7,8)],[(1,2),(5,6)],[(1,4),(5,8)]),
        cross(7,"d''8 d' d'' fis'' fis' fis'' a'' a' a'' g'' g' g''",[(1,3),(4,6),(7,9),(10,12)],[(1,4),(7,10)],[(1,3),(4,6),(7,9),(10,12)]),
        cross(9,"d''8 d' d'' fis'' fis' fis'' a'' a' a'' g'' g' g''",[(2,3),(5,6),(8,9),(11,12)],[(1,2),(4,5),(7,8),(10,11)],[(1,3),(4,6),(7,9),(10,12)])]) + bar


def changes():
    # The lower alternative of 36 shares the dotted notes of the upper bowing.
    bar = r' \bar "||" '
    key = r'\key e \major '
    up = "e'16 gis' b' e'' gis'' b''"
    full = up + " a'' fis'' dis'' b' a' fis'"
    def variation(n, top=(), bottom=(), a=(), b=(), notes=up, marks=None, low=None):
        rhythms = {
            36: "16. 32 16. 32 16. 32",
            38: "16 32 32 16 32 32",
            40: "32 32 16 32 32 16",
            42: "16 16 16 16 8 8",
            44: "8 8 16 16 16 16",
            46: "8 16 16 16 16 8",
        }
        if n in rhythms:
            notes = ' '.join(p + t for p, t in zip(up.replace('16','').split(), rhythms[n].split(), strict=True))
        return alternatives(notes, (top, marks or {'-':a}), (bottom, low or {'-':b}),
            [(1,6),(7,12)] if notes == full else [(1,6)], n)
    def row(*items):
        return key + bar.join(items) + bar
    yield 'changesA', row(r'\time 6/4 ' + alternatives(full.replace('16','8'),
        ([],{'>':[3,5,7,9]}),([],{'>':[1,11]}),[(1,2),(3,4),(5,6),(7,8),(9,10),(11,12)],1, single=True),
        r'\time 3/8 ' + variation(2,[(1,2)],[(2,3)],[3,4,5,6],[1,4,5,6]),
        variation(4,[(3,4)],[(4,5)],[1,2,5,6],[1,2,3,6]),
        variation(6,[(1,2),(3,4),(5,6)],[(1,2),(5,6)],[],[3,4]))
    yield 'changesB', row(r'\omit Staff.TimeSignature '+variation(8,[(3,4),(5,6)],[(1,2),(3,4)],[1,2],[5,6]),
        variation(10,[(1,2),(4,5)],[(2,3),(5,6)],[3,6],[1,4]),
        variation(12,[(2,3),(4,5)],[(2,3),(4,5)],[1,6],low={'.':[1,3,4,5,6],'-':[2],'>':[1,3,5]}),
        variation(14,[(1,3)],[(2,4)],[4,5,6],[1,5,6]),
        variation(16,[(3,5)],[(4,6)],[1,2,6],[1,2,3]))
    yield 'changesC', row(r'\time 3/8 '+variation(18,[(1,4)],[(3,6)],[5,6],[1,2]),
        r'\time 6/8 '+variation(20,[(2,5),(8,11)],[(1,4),(5,8)],[1,6,7,12],[9,10,11,12],full),
        r'\time 3/8 '+variation(22,[(2,3),(4,6)],[(2,4),(5,6)],[1],[1]))
    yield 'changesD', row(r'\time 6/8 '+variation(24,[(1,5),(8,12)],[(2,6),(7,11)],[6,7],[1,12],full),
        r'\time 3/8 '+variation(26,[(1,3),(5,6)],[(1,3),(4,5)],[4],[6]),
        variation(28,[(1,2),(4,6)],[(1,2),(3,5)],[3],[6]),
        variation(30,[(2,3),(4,6)],[(2,4),(5,6)],[1],[1]))
    yield 'changesE', row(r'\time 6/8 '+variation(32,[(2,3),(4,6),(8,9),(10,12)],[(2,4),(5,7),(8,10),(11,13)],notes=full,
        marks={'.':range(1,13),r'\upbow':[7],'>':[7]},low={'.':range(1,13),'>':[1,7]}),
        r'\time 3/8 '+variation(34,[(2,6)],[(1,6)],marks={'.':range(1,7)},low={'.':range(1,7)}),
        variation(36,[(1,2),(5,6)],[(1,2),(3,4),(5,6)],marks={'.':[2,6],r'\upbow':[3],r'\downbow':[4]},low={'>':[1,3,5],'.':[2,4,6]}),
        r'\time 2/8 '+variation(38,[],[(2,4),(5,7)],marks={'.':[1,4],'-':[2,3,5,6]},low={'.':[1]}))
    yield 'changesF', row(r'\time 2/8 '+variation(40,[],[(1,3),(4,6)],marks={'-':[1,2,4,5],'.':[3,6]}),
        r'\time 2/4 '+variation(42,[(1,2)],[(2,3)],marks={'-':[3,4],'.':[5,6]},low={'.':[5,6]}),
        variation(44,[(4,6)],[(3,5)],marks={'.':[1,2,3]},low={'.':[1,2,6]}),
        variation(46,[(2,3)],[(3,4)],marks={'.':[1,4,5,6]},low={'.':[1,2,5,6]}))
    yield 'changesG', row(r'\numericTimeSignature \time 4/4 '+alternatives("e'16 gis' b' e'' e''16 gis''8 b''16 a''16 fis'' dis'' b' b'16 a'8 fis'16",
        ([(4,5),(11,12)],{">":[6,8,11,13],r'\upbow':[7],r'\downbow':[8]}),
        ([(6,7),(13,14)],{'>':[1,4],r'\downbow':[7],r'\upbow':[8,14]}),[(1,4),(5,7),(8,11),(12,14)],48),
        alternatives("e'16 gis'8 b'16 b'16 e'' gis'' b'' a''16 fis''8 dis''16 dis''16 b' a' fis'",
        ([(3,4),(10,11)],{">":[1,2,3,8,9,10]}), ([(3,5),(10,12)],{'-':[5,12]}),
        [(1,3),(4,7),(8,10),(11,14)],50))
