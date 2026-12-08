// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing

struct InstrumentTargetGradeTests {
}

// MARK: -

extension InstrumentTargetGradeTests {
    @Test
    func allCases_widestFirst() {
        #expect(Instrument.TargetGrade.allCases == [.professional, .amateur])
    }

    @Test
    func codingRoundTrip() throws {
        for grade in Instrument.TargetGrade.allCases {
            #expect(try IvorInstrumentTests.codingRoundTrip(grade) == grade)
        }
    }

    @Test
    func decode_possibleThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.TargetGrade.self, #""possible""#)
        }
    }

    @Test
    func description() {
        #expect(Instrument.TargetGrade.professional.description == "professional")
        #expect(Instrument.TargetGrade.amateur.description == "amateur")
    }

    @Test
    func encode() throws {
        #expect(try encodedJSON(Instrument.TargetGrade.amateur) == #""amateur""#)
    }

    @Test
    func grade() {
        #expect(Instrument.TargetGrade.professional.grade == .professional)
        #expect(Instrument.TargetGrade.amateur.grade == .amateur)
    }
}
