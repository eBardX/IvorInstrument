// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogEntryPercussionTests {
}

// MARK: -

extension InstrumentCatalogEntryPercussionTests {
    @Test
    func percussion_family() {
        for entry in InstrumentCatalog.Entry.percussion {
            #expect(entry.profile.family == .percussion, "\(entry.catalogID)")
        }
    }

    @Test
    func percussion_scoreOrder() {
        let ids = InstrumentCatalog.Entry.percussion.map(\.catalogID.stringValue)

        #expect(ids == ["timpani",
                        "glockenspiel",
                        "xylophone",
                        "marimba",
                        "vibraphone",
                        "tubular-bells"])
    }

    @Test
    func tubularBells() throws {
        let entry = InstrumentCatalog.Entry.tubularBells

        #expect(entry.catalogID == "tubular-bells")
        #expect(entry.name == "Tubular Bells")
        #expect(entry.shortName == "T. Bells")
        #expect(try entry.profile == Instrument.Profile(family: .percussion,
                                                        soundID: "pitched-percussion.tubular-bells",
                                                        defaultProgram: makeProgram(15),
                                                        ranges: makeRanges("C4...F5"),
                                                        clefs: [.treble],
                                                        pedals: [.sustain]))
    }
}
