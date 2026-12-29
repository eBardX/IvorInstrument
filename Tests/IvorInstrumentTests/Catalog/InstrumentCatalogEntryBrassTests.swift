// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryBrassTests {
}

// MARK: -

extension InstrumentCatalogEntryBrassTests {
    @Test
    func brass_family() {
        for entry in InstrumentCatalog.Entry.brass {
            #expect(entry.profile.family == .brass, "\(entry.catalogID)")
        }
    }

    @Test
    func brass_scoreOrder() {
        let ids = InstrumentCatalog.Entry.brass.map(\.catalogID.stringValue)

        #expect(ids == ["horn-in-f",
                        "trumpet-in-c",
                        "trumpet-in-b-flat",
                        "trombone",
                        "bass-trombone",
                        "tuba"])
    }

    @Test
    func trumpetInC() throws {
        let entry = InstrumentCatalog.Entry.trumpetInC

        #expect(entry.catalogID == "trumpet-in-c")
        #expect(entry.name == "Trumpet in C")
        #expect(entry.shortName == "Tpt.")
        #expect(try entry.profile == Instrument.Profile(family: .brass,
                                                        soundID: "brass.trumpet.c",
                                                        defaultProgram: makeProgram(57),
                                                        ranges: makeRanges("F♯3...E6 | F♯3...C6 | F♯3...G5"),
                                                        clefs: [.treble],
                                                        pedals: [],
                                                        maximumPolyphony: 1))
    }
}
