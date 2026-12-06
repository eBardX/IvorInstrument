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
                        "double-bass",
                        "five-string-double-bass",
                        "viola-d-amore",
                        "treble-viol",
                        "tenor-viol",
                        "bass-viol",
                        "violone",
                        "fiddle",
                        "hardanger-fiddle",
                        "hurdy-gurdy",
                        "erhu"])
    }

    @Test
    func violaDAmore() throws {
        let entry = InstrumentCatalog.Entry.violaDAmore

        #expect(entry.catalogID == "viola-d-amore")
        #expect(entry.name == "Viola d’Amore")
        #expect(entry.shortName == "Vla. d’am.")
        #expect(try entry.profile == Instrument.Profile(family: .bowedString,
                                                        soundID: "strings.viola-damore",
                                                        defaultProgram: makeProgram(42)))
    }
}
