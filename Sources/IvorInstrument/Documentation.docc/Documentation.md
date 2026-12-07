# ``IvorInstrument``

@Metadata {
    @PageColor(blue)
}

Musical instrument definitions.

## Overview

The IvorInstrument framework describes the instruments a piece of music is written for:
what each one is called, which family it belongs to, the MusicXML standard sound it
corresponds to, the General MIDI program it sounds as by default, and, for a transposing
instrument, the interval it sounds from its written pitch. A built-in catalog
holds definitions of common orchestral, band, keyboard, plucked-string, vocal,
pitched-percussion and electronic instruments, ready to be copied into a work.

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

### Matching imported instruments

``InstrumentCatalog/match(name:soundID:transposition:)`` finds the entry an imported
instrument corresponds to: by its sound ID if some entry carries it, otherwise by name or
short name (ignoring case, diacritics, part numbers and how a key is spelled), then keeping
only the entries that agree with whatever the file says about transposition, and settling a
tie on the entry marked primary. A copy of the matched entry is made with
``Instrument/init(copying:name:shortName:)``, keeping the file’s labels.

### Updating copies

When the catalog changes an entry, ``InstrumentCatalog/pendingUpdate(for:)`` reports what a
copy of it would take up. ``Instrument/replaceProfile(from:)`` takes the entry’s profile,
discarding any edits; ``Instrument/refreshSnapshot(from:)`` keeps the copy’s own profile and
stops reporting the change.

## Topics

### Instrument definitions

- ``Instrument``
- ``Instrument/Profile``
- ``Instrument/Family``
- ``Instrument/DefaultProgram``
- ``Instrument/SoundID``
- ``Instrument/Transposition``

### The catalog

- ``InstrumentCatalog``
- ``InstrumentCatalog/Entry``
- ``Instrument/CatalogID``
- ``Instrument/Origin``
- ``InstrumentCatalog/TranspositionHint``
- ``InstrumentCatalog/PendingUpdate``

### Harps

- ``HarpString``
- ``HarpPedals``
- ``HarpMuffle``
- ``HarpPedalRules``
