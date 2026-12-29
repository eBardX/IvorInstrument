// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryTests {
}

// MARK: -

extension InstrumentCatalogEntryTests {
    @Test
    func clarinetInBFlat() throws {
        let entry = InstrumentCatalog.Entry.clarinetInBFlat

        #expect(entry.catalogID == "clarinet-in-b-flat")
        #expect(entry.name == "Clarinet in B♭")
        #expect(entry.shortName == "Cl.")
        #expect(try entry.profile == Instrument.Profile(family: .woodwind,
                                                        soundID: "wind.reed.clarinet.bflat",
                                                        defaultProgram: makeProgram(72),
                                                        transposition: makeTransposition("-M2"),
                                                        ranges: makeRanges("E3...C7 | E3...A6 | E3...C6"),
                                                        clefs: [.treble],
                                                        pedals: [],
                                                        maximumPolyphony: 1))
    }

    @Test
    func id() {
        #expect(InstrumentCatalog.Entry.tuba.id == "tuba")
    }

    @Test
    func instrument_copiesEntry() {
        let entry = InstrumentCatalog.Entry.clarinetInA
        let copy = entry.instrument()

        #expect(copy.name == entry.name)
        #expect(copy.shortName == entry.shortName)
        #expect(copy.profile == entry.profile)
        #expect(copy.origin?.catalogID == entry.catalogID)
        #expect(copy.origin?.snapshot == entry.profile)
        #expect(!copy.isEdited)
    }

    @Test
    func instrument_everyEntry() {
        for entry in InstrumentCatalog.entries {
            let copy = entry.instrument()

            #expect(copy.name == entry.name, "\(entry.catalogID)")
            #expect(!copy.isEdited, "\(entry.catalogID)")
        }
    }
}
