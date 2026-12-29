// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryBowedStringsTests {
}

// MARK: -

extension InstrumentCatalogEntryBowedStringsTests {
    @Test
    func bowedStrings_family() {
        for entry in InstrumentCatalog.Entry.bowedStrings {
            #expect(entry.profile.family == .bowedString, "\(entry.catalogID)")
        }
    }

    @Test
    func bowedStrings_scoreOrder() {
        let ids = InstrumentCatalog.Entry.bowedStrings.map(\.catalogID.stringValue)

        #expect(ids == ["violin",
                        "viola",
                        "cello",
                        "double-bass"])
    }

    @Test
    func doubleBass() throws {
        let entry = InstrumentCatalog.Entry.doubleBass

        #expect(entry.catalogID == "double-bass")
        #expect(entry.name == "Double Bass")
        #expect(entry.shortName == "Cb.")
        #expect(try entry.profile == Instrument.Profile(family: .bowedString,
                                                        soundID: "strings.contrabass",
                                                        defaultProgram: makeProgram(44),
                                                        transposition: makeTransposition("-P8"),
                                                        ranges: makeRanges("E2...G5 | E2...D5 | E2...E4"),
                                                        clefs: [.bass, .tenor, .treble],
                                                        pedals: [],
                                                        maximumPolyphony: 2))
    }
}
