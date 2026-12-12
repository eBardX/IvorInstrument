// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import IvorTuning
import Testing

struct InstrumentRangesTests {
}

// MARK: -

extension InstrumentRangesTests {
    @Test
    func codingRoundTrip() throws {
        for text in ["E3...C7 | E3...A6 | E3...C6", "E1...B♭1, C2...F5 | E2...D5", "A0...C8", "C2...C4 | C2...C4"] {
            let ranges = try makeRanges(text)

            #expect(try IvorInstrumentTests.codingRoundTrip(ranges) == ranges)
        }
    }

    @Test
    func decode_invalidThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Ranges.self, #"{"possible":["E3...C7"],"amateur":["E2...C6"]}"#)
        }

        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Ranges.self, #"{"possible":[]}"#)
        }

        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Ranges.self, #"{"professional":["E3...C7"]}"#)
        }
    }

    @Test
    func decode_leftOutGradesFallBack() throws {
        let ranges = try decodeJSON(Instrument.Ranges.self, #"{"amateur":["E3...C6"],"possible":["E3...C7"]}"#)

        #expect(ranges.professional == nil)
        #expect(try ranges.amateur == [span("E3...C6")])
    }

    @Test
    func encode_leavesOutFallingBackGrades() throws {
        #expect(try encodedJSON(makeRanges("A0...C8")) == #"{"possible":["A0...C8"]}"#)
        #expect(try encodedJSON(makeRanges("E1...B♭1, C2...F5 | E2...D5 | F2...B♭4"))
                == #"{"amateur":["F2...B♭4"],"possible":["E1...B♭1","C2...F5"],"professional":["E2...D5"]}"#)
    }

    @Test
    func init_amateurOutsidePossibleWhenProfessionalFallsBack() throws {
        #expect(throws: Instrument.Ranges.ValidationError.notNested(.amateur)) {
            try Instrument.Ranges(possible: [span("E3...C7")],
                                  amateur: [span("D3...C6")])
        }

        let ranges = try Instrument.Ranges(possible: [span("E3...C7")],
                                           amateur: [span("E3...C6")])

        #expect(try ranges.spans(for: .professional) == [span("E3...C7")])
    }

    @Test
    func init_amateurOutsideProfessionalThrows() throws {
        #expect(throws: Instrument.Ranges.ValidationError.notNested(.amateur)) {
            try makeRanges("E3...C7 | E3...A6 | E3...B6")
        }
    }

    @Test
    func init_emptyGradeThrows() throws {
        #expect(throws: Instrument.Ranges.ValidationError.noSpans(.possible)) {
            try Instrument.Ranges(possible: [])
        }

        #expect(throws: Instrument.Ranges.ValidationError.noSpans(.professional)) {
            try Instrument.Ranges(possible: [span("E3...C7")],
                                  professional: [])
        }
    }

    @Test
    func init_gapAcrossEnharmonics() throws {
        // B♯1 is C2: no semitone is missing.
        #expect(throws: Instrument.Ranges.ValidationError.spansNotSeparated(.possible)) {
            try makeRanges("E1...B♯1, C♯2...F5")
        }
    }

    @Test
    func init_gapRequired() throws {
        // B♭1 and C2 leave out B1.
        let trombone = try makeRanges("E1...B♭1, C2...F5")

        #expect(trombone.possible.count == 2)

        // B1 and C2 touch: one span.
        #expect(throws: Instrument.Ranges.ValidationError.spansNotSeparated(.possible)) {
            try makeRanges("E1...B1, C2...F5")
        }

        // Overlapping.
        #expect(throws: Instrument.Ranges.ValidationError.spansNotSeparated(.possible)) {
            try makeRanges("E1...D2, C2...F5")
        }

        // Out of order.
        #expect(throws: Instrument.Ranges.ValidationError.spansNotSeparated(.professional)) {
            try makeRanges("E1...F5 | C3...F4, E1...B♭1")
        }
    }

    @Test
    func init_professionalOutsidePossibleThrows() throws {
        #expect(throws: Instrument.Ranges.ValidationError.notNested(.professional)) {
            try makeRanges("E3...C7 | D3...A6")
        }

        // Inside the possible range's ends but across its gap.
        #expect(throws: Instrument.Ranges.ValidationError.notNested(.professional)) {
            try makeRanges("E1...B♭1, C2...F5 | A1...D5")
        }
    }

    @Test
    func init_singlePitchSpans() throws {
        let ranges = try makeRanges("B♭1, E2...F5 | E2...D5")

        #expect(ranges.possible.first?.isSinglePitch == true)
    }

    @Test
    func sounding_compoundInterval() throws {
        let ranges = try makeRanges("B♭3...C7 | B♭3...F♯6 | B♭3...D6")
        let sounding = try #require(ranges.sounding(through: makeTransposition("-M9")))

        #expect(try sounding == makeRanges("A♭2...B♭5 | A♭2...E5 | A♭2...C5"))
    }

    @Test
    func sounding_downAMajorSecond() throws {
        let ranges = try makeRanges("E3...C7 | E3...A6 | E3...C6")
        let sounding = try #require(ranges.sounding(through: makeTransposition("-M2")))

        #expect(try sounding == makeRanges("D3...B♭6 | D3...G6 | D3...B♭5"))
    }

    @Test
    func sounding_keepsGapsAndSinglePitches() throws {
        let ranges = try makeRanges("B♭1, E2...F5")
        let sounding = try #require(ranges.sounding(through: makeTransposition("+P8")))

        #expect(try sounding == makeRanges("B♭2, E3...F6"))
        #expect(sounding.professional == nil)
    }

    @Test
    func sounding_noTransposition() throws {
        let ranges = try makeRanges("E3...C7")

        #expect(ranges.sounding(through: nil) == ranges)
        #expect(ranges.written(fromSounding: nil) == ranges)
    }

    //
    // D𝄪4 lies within C4–E4 by height, but raising it an augmented unison would need a triple
    // sharp, while the possible range moves without trouble.
    //

    @Test
    func sounding_unmovableAmateurIsNil() throws {
        let ranges = try Instrument.Ranges(possible: [span("C4...E4")],
                                           amateur: [Instrument.Ranges.Span(pitch("Dx4"))])

        #expect(try ranges.sounding(through: makeTransposition("+A1")) == nil)
    }

    @Test
    func sounding_unmovableBoundIsNil() throws {
        let ranges = try makeRanges("C0...C8 | C1...C7")

        #expect(try ranges.sounding(through: makeTransposition("-P15")) == nil)
    }

    @Test
    func sounding_unmovableProfessionalIsNil() throws {
        let ranges = try Instrument.Ranges(possible: [span("C4...E4")],
                                           professional: [Instrument.Ranges.Span(pitch("Dx4"))])

        #expect(try ranges.sounding(through: makeTransposition("+A1")) == nil)
    }

    @Test
    func spans_fallback() throws {
        let full = try makeRanges("E3...C7 | E3...A6 | E3...C6")

        #expect(try full.spans(for: .possible) == [span("E3...C7")])
        #expect(try full.spans(for: .professional) == [span("E3...A6")])
        #expect(try full.spans(for: .amateur) == [span("E3...C6")])

        let possibleOnly = try makeRanges("A0...C8")

        #expect(try possibleOnly.spans(for: .professional) == [span("A0...C8")])
        #expect(try possibleOnly.spans(for: .amateur) == [span("A0...C8")])

        let noAmateur = try makeRanges("C2...C4 | D2...A3")

        #expect(try noAmateur.spans(for: .amateur) == [span("D2...A3")])
    }

    @Test
    func written_undoesSounding() throws {
        for transposition in ["-M2", "-M9", "+P8", "-P5", "-m3"] {
            let ranges = try makeRanges("F♯2...C6 | C3...A5 | G3...F5")
            let moved = try #require(ranges.sounding(through: makeTransposition(transposition)))

            #expect(try moved.written(fromSounding: makeTransposition(transposition)) == ranges)
        }
    }
}
