// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryWoodwindsTests {
}

// MARK: -

extension InstrumentCatalogEntryWoodwindsTests {
    @Test
    func bassetHorn() throws {
        let entry = InstrumentCatalog.Entry.bassetHorn

        #expect(entry.catalogID == "basset-horn")
        #expect(entry.name == "Basset Horn")
        #expect(entry.shortName == "Bst. Hn.")
        #expect(try entry.profile == Instrument.Profile(family: .woodwind,
                                                        soundID: "wind.reed.basset-horn",
                                                        defaultProgram: makeProgram(72),
                                                        transposition: makeTransposition("-P5")))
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
                        "soprano-recorder",
                        "alto-recorder",
                        "tenor-recorder",
                        "bass-recorder",
                        "oboe",
                        "oboe-d-amore",
                        "english-horn",
                        "clarinet-in-e-flat",
                        "clarinet-in-b-flat",
                        "clarinet-in-a",
                        "basset-horn",
                        "alto-clarinet",
                        "bass-clarinet",
                        "contrabass-clarinet",
                        "bassoon",
                        "contrabassoon",
                        "soprano-saxophone",
                        "alto-saxophone",
                        "tenor-saxophone",
                        "baritone-saxophone",
                        "bass-saxophone",
                        "harmonica"])
    }
}
