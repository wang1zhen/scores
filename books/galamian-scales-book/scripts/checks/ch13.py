"""Whole-tone scales. Count the lead-in and the final tonic independently."""
from exercises import BOOK, INSTRUMENTS, semitones, systems


def check() -> list[str]:
    errors = []
    for instrument, root in zip(INSTRUMENTS, (43, 36, 24)):
        folder = BOOK / "ly" / instrument / "13-whole-tone-scale"
        cello = instrument == "03-cello"
        expected = {}
        rows = []
        for offset in range(3):
            n = root + offset
            rows.append([n + 2, *range(n, n + 22, 2), *range(n + 22, n - 1, -2)])
        if not cello:
            rows[-1].append(root)
        expected[1] = rows
        rows = []
        for offset in ([0] if cello else [0, 1]):
            for j in range(7 if cello else 4):
                n = root + offset + 4 * j
                rows.append([*range(n, n + 24, 2), *range(n + 24, n, -2)])
            rows[-1].append(n)
        expected[2] = rows
        for j in range(5):
            n = root + 2 + 3 * j
            expected[4 + j] = [list(range(n, n + 36, 2)), list(range(n + 36, n, -2))]
        expected[8][-1].append(n)
        for number, rows in expected.items():
            files = list(folder.glob(f"{number:03}-*.ly"))
            if len(files) != 1:
                errors.append(f"{instrument} Ch 13: expected one example {number}")
                continue
            actual = [list(map(semitones, row)) for row in systems(files[0])]
            if actual != rows:
                errors.append(f"{instrument} Ch 13: check whole tones in {files[0].name}")
    return errors
