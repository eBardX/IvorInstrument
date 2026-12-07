// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryBrassTests {
}

// MARK: -

extension InstrumentCatalogEntryBrassTests {
    @Test
    func brass_family() {
        for entry in InstrumentCatalog.Entry.brass {
            #expect(entry.profile.family == .brass, "\(entry.catalogID)")
        }
    }

    @Test
    func brass_scoreOrder() {
        let ids = InstrumentCatalog.Entry.brass.map(\.catalogID.stringValue)

        #expect(ids == ["horn-in-f",
                        "horn-in-e-flat",
                        "piccolo-trumpet-in-b-flat",
                        "trumpet-in-d",
                        "trumpet-in-c",
                        "trumpet-in-b-flat",
                        "cornet-in-b-flat",
                        "flugelhorn",
                        "mellophone",
                        "wagner-tuba-in-b-flat",
                        "wagner-tuba-in-f",
                        "alto-trombone",
                        "trombone",
                        "bass-trombone",
                        "euphonium",
                        "baritone-horn",
                        "tuba"])
    }

    @Test
    func wagnerTubaInF() throws {
        let entry = InstrumentCatalog.Entry.wagnerTubaInF

        #expect(entry.catalogID == "wagner-tuba-in-f")
        #expect(entry.name == "Wagner Tuba in F")
        #expect(entry.shortName == "W. Tba.")
        #expect(try entry.profile == Instrument.Profile(family: .brass,
                                                        soundID: "brass.wagner-tuba",
                                                        defaultProgram: makeProgram(61),
                                                        transposition: makeTransposition("-P5")))
    }
}
