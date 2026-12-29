// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryKeyboardsTests {
}

// MARK: -

extension InstrumentCatalogEntryKeyboardsTests {
    @Test
    func celesta() throws {
        let entry = InstrumentCatalog.Entry.celesta

        #expect(entry.catalogID == "celesta")
        #expect(entry.name == "Celesta")
        #expect(entry.shortName == "Cel.")
        #expect(try entry.profile == Instrument.Profile(family: .keyboard,
                                                        soundID: "keyboard.celesta",
                                                        defaultProgram: makeProgram(9),
                                                        transposition: makeTransposition("+P8"),
                                                        ranges: makeRanges("C3...C7"),
                                                        clefs: [.treble, .bass],
                                                        pedals: [.sustain],
                                                        maximumPolyphony: 10))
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
                        "celesta",
                        "organ"])
    }
}
