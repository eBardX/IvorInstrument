// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryWoodwindsTests {
}

// MARK: -

extension InstrumentCatalogEntryWoodwindsTests {
    @Test
    func bassClarinet() throws {
        let entry = InstrumentCatalog.Entry.bassClarinet

        #expect(entry.catalogID == "bass-clarinet")
        #expect(entry.name == "Bass Clarinet")
        #expect(entry.shortName == "B. Cl.")
        #expect(try entry.profile == Instrument.Profile(family: .woodwind,
                                                        soundID: "wind.reed.clarinet.bass",
                                                        defaultProgram: makeProgram(72),
                                                        transposition: makeTransposition("-M9"),
                                                        ranges: makeRanges("C3...G6 | C3...E6 | E♭3...C6"),
                                                        clefs: [.treble],
                                                        pedals: [],
                                                        maximumPolyphony: 1))
    }

    @Test
    func woodwinds_family() {
        for entry in InstrumentCatalog.Entry.woodwinds {
            #expect(entry.profile.family == .woodwind, "\(entry.catalogID)")
        }
    }

    @Test
    func woodwinds_scoreOrder() {
        let ids = InstrumentCatalog.Entry.woodwinds.map(\.catalogID.stringValue)

        #expect(ids == ["piccolo",
                        "flute",
                        "alto-flute",
                        "bass-flute",
                        "oboe",
                        "english-horn",
                        "clarinet-in-b-flat",
                        "clarinet-in-a",
                        "bass-clarinet",
                        "bassoon",
                        "contrabassoon",
                        "soprano-saxophone",
                        "alto-saxophone",
                        "tenor-saxophone",
                        "baritone-saxophone"])
    }
}
