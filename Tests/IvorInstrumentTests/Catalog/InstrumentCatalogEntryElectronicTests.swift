// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryElectronicTests {
}

// MARK: -

extension InstrumentCatalogEntryElectronicTests {
    @Test
    func electronic_family() {
        for entry in InstrumentCatalog.Entry.electronic {
            #expect(entry.profile.family == .electronic, "\(entry.catalogID)")
        }
    }

    @Test
    func electronic_scoreOrder() {
        let ids = InstrumentCatalog.Entry.electronic.map(\.catalogID.stringValue)

        #expect(ids == ["theremin",
                        "ondes-martenot",
                        "synthesizer"])
    }

    @Test
    func ondesMartenot() throws {
        let entry = InstrumentCatalog.Entry.ondesMartenot

        #expect(entry.catalogID == "ondes-martenot")
        #expect(entry.name == "Ondes Martenot")
        #expect(entry.shortName == "O. M.")
        #expect(try entry.profile == Instrument.Profile(family: .electronic,
                                                        soundID: "keyboard.ondes-martenot",
                                                        defaultProgram: makeProgram(81)))
    }
}
