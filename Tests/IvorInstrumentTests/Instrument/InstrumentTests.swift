// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentTests {
}

// MARK: -

extension InstrumentTests {
    @Test
    func codingRoundTrip_catalogCopy() throws {
        var copy = InstrumentCatalog.Entry.clarinetInBFlat.instrument()

        copy.profile.defaultProgram = try makeProgram(73)

        let decoded = try codingRoundTrip(copy)

        #expect(decoded == copy)
        #expect(decoded.isEdited)
    }

    @Test
    func codingRoundTrip_plain() throws {
        let instrument = try makeInstrument("Flute 1",
                                            shortName: "Fl. 1",
                                            profile: Instrument.Profile(defaultProgram: makeProgram(74)))

        #expect(try codingRoundTrip(instrument) == instrument)
    }

    @Test
    func decode_emptyNameThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.self, #"{"name":"  ","profile":{}}"#)
        }
    }

    @Test
    func decode_normalizesNames() throws {
        let instrument = try decodeJSON(Instrument.self,
                                        #"{"name":" Flute\n 1 ","shortName":"  ","profile":{}}"#)

        #expect(instrument.name == "Flute 1")
        #expect(instrument.shortName == nil)
    }

    @Test
    func encode_leavesOutAbsentFields() throws {
        #expect(try encodedJSON(Instrument.vanilla) == #"{"name":"Vanilla","profile":{}}"#)
    }

    @Test
    func init_emptyNameReturnsNil() {
        #expect(Instrument(name: "") == nil)
        #expect(Instrument(name: " \n\t ") == nil)
    }

    @Test
    func init_emptyShortNameBecomesNil() throws {
        #expect(try makeInstrument("Flute", shortName: "   ").shortName == nil)
    }

    @Test
    func init_normalizesNameAndShortName() throws {
        let instrument = try makeInstrument("  Clarinet\n in B♭ ",
                                            shortName: " Cl.  1 ")

        #expect(instrument.name == "Clarinet in B♭")
        #expect(instrument.shortName == "Cl. 1")
        #expect(instrument.origin == nil)
    }

    @Test
    func isEdited_catalogCopyUnedited() {
        #expect(!InstrumentCatalog.Entry.violin.instrument().isEdited)
    }

    @Test
    func isEdited_changedProfile() {
        var copy = InstrumentCatalog.Entry.violin.instrument()

        copy.profile.family = .woodwind

        #expect(copy.isEdited)
    }

    @Test
    func isEdited_falseWithoutOrigin() throws {
        let instrument = try makeInstrument("Synth",
                                            profile: Instrument.Profile(family: .electronic))

        #expect(!instrument.isEdited)
    }

    @Test
    func isEdited_renamingIsNotAnEdit() {
        var copy = InstrumentCatalog.Entry.violin.instrument()

        copy.rename(to: "Violin I")
        copy.setShortName("Vln. I")

        #expect(!copy.isEdited)
    }

    @Test
    func rename_emptyNameKeepsName() {
        var instrument = Instrument.vanilla

        let renamed = instrument.rename(to: "  ")

        #expect(!renamed)
        #expect(instrument.name == "Vanilla")
    }

    @Test
    func rename_normalizes() {
        var instrument = Instrument.vanilla

        let renamed = instrument.rename(to: " Grand\nPiano ")

        #expect(renamed)
        #expect(instrument.name == "Grand Piano")
    }

    @Test
    func setShortName() {
        var instrument = Instrument.vanilla

        instrument.setShortName(" Pno. ")

        #expect(instrument.shortName == "Pno.")

        instrument.setShortName("")

        #expect(instrument.shortName == nil)

        instrument.setShortName("Pno.")
        instrument.setShortName(nil)

        #expect(instrument.shortName == nil)
    }

    @Test
    func vanilla() {
        #expect(Instrument.vanilla.name == "Vanilla")
        #expect(Instrument.vanilla.shortName == nil)
        #expect(Instrument.vanilla.profile.isEmpty)
        #expect(Instrument.vanilla.origin == nil)
    }
}
