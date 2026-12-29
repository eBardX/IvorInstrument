// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryPluckedStringsTests {
}

// MARK: -

extension InstrumentCatalogEntryPluckedStringsTests {
    @Test
    func guitar() throws {
        let entry = InstrumentCatalog.Entry.guitar

        #expect(entry.catalogID == "guitar")
        #expect(entry.name == "Guitar")
        #expect(entry.shortName == "Gtr.")
        #expect(try entry.profile == Instrument.Profile(family: .pluckedString,
                                                        soundID: "pluck.guitar.nylon-string",
                                                        defaultProgram: makeProgram(25),
                                                        transposition: makeTransposition("-P8"),
                                                        ranges: makeRanges("E3...B5 | E3...A5 | E3...E5"),
                                                        clefs: [.treble],
                                                        pedals: [],
                                                        maximumPolyphony: 6))
    }

    @Test
    func pluckedStrings_family() {
        for entry in InstrumentCatalog.Entry.pluckedStrings {
            #expect(entry.profile.family == .pluckedString, "\(entry.catalogID)")
        }
    }

    @Test
    func pluckedStrings_scoreOrder() {
        let ids = InstrumentCatalog.Entry.pluckedStrings.map(\.catalogID.stringValue)

        #expect(ids == ["harp",
                        "guitar"])
    }
}
