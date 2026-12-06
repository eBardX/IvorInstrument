// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryVoicesTests {
}

// MARK: -

extension InstrumentCatalogEntryVoicesTests {
    @Test
    func treble() throws {
        let entry = InstrumentCatalog.Entry.treble

        #expect(entry.catalogID == "treble")
        #expect(entry.name == "Treble")
        #expect(entry.shortName == "Tr.")
        #expect(try entry.profile == Instrument.Profile(family: .voice,
                                                        soundID: "voice.child",
                                                        defaultProgram: makeProgram(54)))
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
                        "countertenor",
                        "tenor",
                        "baritone",
                        "bass",
                        "treble"])
    }
}
