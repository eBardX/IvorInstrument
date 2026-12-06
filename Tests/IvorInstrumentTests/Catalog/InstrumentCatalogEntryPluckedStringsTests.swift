// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryPluckedStringsTests {
}

// MARK: -

extension InstrumentCatalogEntryPluckedStringsTests {
    @Test
    func leverHarp() throws {
        let entry = InstrumentCatalog.Entry.leverHarp

        #expect(entry.catalogID == "lever-harp")
        #expect(entry.name == "Lever Harp")
        #expect(entry.shortName == "Hp.")
        #expect(try entry.profile == Instrument.Profile(family: .pluckedString,
                                                        soundID: "pluck.celtic-harp",
                                                        defaultProgram: makeProgram(47)))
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
                        "lever-harp",
                        "guitar",
                        "steel-string-guitar",
                        "electric-guitar",
                        "bass-guitar",
                        "fretless-bass-guitar",
                        "mandolin",
                        "banjo",
                        "ukulele",
                        "lute",
                        "theorbo",
                        "sitar",
                        "koto",
                        "shamisen"])
    }
}
