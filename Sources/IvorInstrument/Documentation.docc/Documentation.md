# ``IvorInstrument``

@Metadata {
    @PageColor(blue)
}

Musical instrument definitions.

## Overview

The IvorInstrument framework describes the instruments a piece of music is written for:
what each one is called, which family it belongs to, the MusicXML standard sound it
corresponds to, and the General MIDI program it sounds as by default. A built-in catalog
holds definitions of common orchestral, band, keyboard, plucked-string, vocal and
pitched-percussion instruments, ready to be copied into a work.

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

## Topics

### Instrument definitions

- ``Instrument``
- ``Instrument/Profile``
- ``Instrument/Family``
- ``Instrument/DefaultProgram``
- ``Instrument/SoundID``

### The catalog

- ``InstrumentCatalog``
- ``InstrumentCatalog/Entry``
- ``Instrument/CatalogID``
- ``Instrument/Origin``

### Harps

- ``HarpString``
- ``HarpPedals``
- ``HarpMuffle``
- ``HarpPedalRules``
