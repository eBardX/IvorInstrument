# ``IvorInstrument``

@Metadata {
    @PageColor(blue)
}

Musical instrument definitions.

## Overview

The IvorInstrument framework describes the instruments a piece of music is written for:
what each one is called, which family it belongs to, the MusicXML standard sound it
corresponds to, the General MIDI program it sounds as by default, for a transposing
instrument the interval it sounds from its written pitch, the pitches it can play, the
clefs its music is written in (``Instrument/Clef``), the pedals and footswitches it has
(``Pedal``), the most notes one player can sound at once (``Instrument/Polyphony``), and
whether it’s a pedal harp. A built-in catalog holds definitions of common orchestral, band,
keyboard, plucked-string, vocal and pitched-percussion instruments, ready to be copied into a
work.

It also holds the value types that describe a pedal harp: its strings, pedal settings,
muffles, and the thresholds used to check pedaling.

```swift
import IvorInstrument

var clarinet = InstrumentCatalog.Entry.clarinetInBFlat.instrument()

clarinet.name                   // "Clarinet in B♭"
clarinet.isEdited               // false

clarinet.rename(to: "Clarinet 1")
clarinet.isEdited               // false: names don't count as edits
```

## Transposition

A transposing instrument sounds at a fixed interval from the pitch it reads: a clarinet in
B♭ sounds a major second lower than written, and a guitar an octave lower. Its profile holds
that interval as an ``Instrument/Transposition``, written to sounding, which is never a
unison: an instrument that sounds as written has no transposition at all.

Pitches are always stored at sounding (concert) pitch. A transposition only decides how they
are written:

- A written key is the concert key moved by the inverse of the transposition. If that takes
  it to seven or more sharps or flats, more than the concert key has, it’s respelled twelve
  fifths toward none: concert B major for a clarinet in B♭ is written in D♭ major, not C♯
  major. A concert key that’s already that far out, and that the transposition doesn’t make
  worse, such as C♯ major on a guitar, stays as spelled.
- A written pitch is the concert pitch moved the same way, and respelled with the key by a
  diminished second (C♯ as D♭), unless that would give it a double accidental.
- Reading a written pitch back undoes both moves. Where two concert spellings write the same
  way (one outside the key, whose respelling was skipped), it gives the one in the key. The
  result always writes the same way and sounds the same.

```swift
let clarinet = try Instrument.Transposition(stringValue: "-M2")
let bMajor = Key.diatonic(fifths: 5, mode: .major)!

clarinet.writtenKey(forConcert: bMajor)                       // D♭ major
clarinet.writtenPitch(forConcert: "B4", concertKey: bMajor)   // D♭5
clarinet.semitones                                            // -2
```

## Ranges

An instrument’s ``Instrument/Ranges`` are the written pitches it can play, in three grades
(``Instrument/Grade``): what it can play at all (possible), what a professional player can be
expected to play, and what an amateur can. A work or part targets professional or amateur
players (``Instrument/TargetGrade``); the possible range is always checked.

- Each grade is a list of ``Instrument/Ranges/Span``s, each from a lowest to a highest
  pitch, both included. A grade’s spans are in ascending order with at least one semitone
  missing between each and the next, such as a trombone’s pedal tones, E1–B♭1, below its
  main range from C2. A span can be a single pitch.
- The possible range is required. A professional or amateur range that isn’t given is the
  same as the next wider grade (``Instrument/Ranges/spans(for:)``), and each grade given lies
  within the next wider one.
- Pitches are compared by their height in 12-tone equal temperament, so B♯3 and C4 are the
  same height, and a span’s ends at the same height must be spelled the same.
- Ranges are written pitch, as the player reads them. A transposing instrument’s sounding
  ranges are its written ranges moved by its transposition
  (``Instrument/Ranges/sounding(through:)``), and
  ``Instrument/Ranges/written(fromSounding:)`` moves them back.

```swift
let clarinet = InstrumentCatalog.Entry.clarinetInBFlat.profile
let ranges = clarinet.ranges!

ranges.formatted(.professional)                                 // "E3–A6"
ranges.sounding(through: clarinet.transposition)!.formatted()   // "D3–B♭6"
```

A span’s string value is its two pitches joined by `...`, such as `"E3...C7"`, or a
single pitch alone, such as `"B♭1"`; ranges are encoded as a span list for each grade
given.

## The catalog

### Matching imported instruments

``InstrumentCatalog/match(names:soundID:transposition:isChoral:)`` finds the entry an
imported instrument corresponds to: by its sound ID if some entry carries it or refines it,
narrowed by the file’s names where several do; otherwise by name, short name or one of an
entry’s alternative names (ignoring case, diacritics, part numbers, plurals, anything in
parentheses and how a key is spelled), with voices matched by name only when the sound or
the work (see ``InstrumentCatalog/looksChoral(_:)``) says they’re voices. It then keeps only
the entries that agree with whatever the file says about transposition, and settles a tie on
the entry marked primary. A copy of the matched entry is made with
``Instrument/init(copying:name:shortName:)``, keeping the file’s labels.

``InstrumentMatcher`` does the same for the entries of the user’s own library, by name and
short name only, so that they can be tried before the catalog. When several match equally well,
``InstrumentMatcher/matches(names:soundID:transposition:isChoral:)`` lists them, to choose from.

### Updating copies

When the catalog changes an entry, ``InstrumentCatalog/pendingUpdate(for:)`` reports what a
copy of it would take up. ``Instrument/replaceProfile(from:)`` takes the entry’s profile,
discarding any edits; ``Instrument/refreshSnapshot(from:)`` keeps the copy’s own profile and
stops reporting the change.

### Copies of library definitions

An app can keep a library of the user’s own definitions, giving each a
``Instrument/LibraryID``. ``Instrument/LibraryEntry/instrument()`` makes a copy that follows
the library: its ``Instrument/origin`` names the library entry, and only records the catalog
entry behind it, if there is one. ``Instrument/LibraryEntry/pendingUpdate(for:)`` reports what
the library has changed since, and a copy takes it up, or not, as it does the catalog’s changes.

To save a definition to the library, keep what ``Instrument/forLibrary(copiedFrom:)`` returns,
which follows the catalog again, and then make the definition it came from a copy of the new
entry with ``Instrument/link(to:)``.

## Topics

### Instrument definitions

- ``Instrument``
- ``Instrument/Profile``
- ``Instrument/Family``
- ``Instrument/DefaultProgram``
- ``Instrument/SoundID``
- ``Instrument/Transposition``
- ``Instrument/Clef``
- ``Instrument/Polyphony``
- ``Pedal``

### Ranges

- ``Instrument/Ranges``
- ``Instrument/Ranges/Span``
- ``Instrument/Grade``
- ``Instrument/TargetGrade``

### The catalog

- ``InstrumentCatalog``
- ``InstrumentCatalog/Entry``
- ``Instrument/CatalogID``
- ``Instrument/Origin``
- ``InstrumentCatalog/TranspositionHint``
- ``Instrument/PendingUpdate``
- ``Instrument/Source``

### The user’s library

- ``Instrument/LibraryEntry``
- ``Instrument/LibraryID``
- ``InstrumentMatcher``

### Harps

- ``HarpString``
- ``HarpPedals``
- ``HarpMuffle``
- ``HarpPedalRules``
