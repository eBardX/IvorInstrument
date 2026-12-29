// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryVoicesTests {
}

// MARK: -

extension InstrumentCatalogEntryVoicesTests {
    @Test
    func tenor() throws {
        let entry = InstrumentCatalog.Entry.tenor

        #expect(entry.catalogID == "tenor")
        #expect(entry.name == "Tenor")
        #expect(entry.shortName == "T.")
        #expect(try entry.profile == Instrument.Profile(family: .voice,
                                                        soundID: "voice.tenor",
                                                        defaultProgram: makeProgram(54),
                                                        transposition: makeTransposition("-P8"),
                                                        ranges: makeRanges("B♭3...D6 | C4...C6 | D4...G5"),
                                                        clefs: [.treble8vb],
                                                        pedals: [],
                                                        maximumPolyphony: 1))
    }

    @Test
    func voices_family() {
        for entry in InstrumentCatalog.Entry.voices {
            #expect(entry.profile.family == .voice, "\(entry.catalogID)")
        }
    }

    @Test
    func voices_scoreOrder() {
        let ids = InstrumentCatalog.Entry.voices.map(\.catalogID.stringValue)

        #expect(ids == ["soprano",
                        "mezzo-soprano",
                        "alto",
                        "tenor",
                        "baritone",
                        "bass"])
    }
}
