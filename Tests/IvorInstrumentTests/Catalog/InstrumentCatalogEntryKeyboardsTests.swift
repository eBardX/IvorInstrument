// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryKeyboardsTests {
}

// MARK: -

extension InstrumentCatalogEntryKeyboardsTests {
    @Test
    func electricPiano() throws {
        let entry = InstrumentCatalog.Entry.electricPiano

        #expect(entry.catalogID == "electric-piano")
        #expect(entry.name == "Electric Piano")
        #expect(entry.shortName == "E. Pno.")
        #expect(try entry.profile == Instrument.Profile(family: .keyboard,
                                                        soundID: "keyboard.piano.electric",
                                                        defaultProgram: makeProgram(5)))
    }

    @Test
    func keyboards_family() {
        for entry in InstrumentCatalog.Entry.keyboards {
            #expect(entry.profile.family == .keyboard, "\(entry.catalogID)")
        }
    }

    @Test
    func keyboards_scoreOrder() {
        let ids = InstrumentCatalog.Entry.keyboards.map(\.catalogID.stringValue)

        #expect(ids == ["piano",
                        "fortepiano",
                        "harpsichord",
                        "clavichord",
                        "celesta",
                        "organ",
                        "harmonium",
                        "electric-piano",
                        "electric-organ",
                        "accordion",
                        "bandoneon"])
    }
}
