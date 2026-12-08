// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing

struct InstrumentGradeTests {
}

// MARK: -

extension InstrumentGradeTests {
    @Test
    func allCases_widestFirst() {
        #expect(Instrument.Grade.allCases == [.possible, .professional, .amateur])
    }

    @Test
    func codingRoundTrip() throws {
        for grade in Instrument.Grade.allCases {
            #expect(try IvorInstrumentTests.codingRoundTrip(grade) == grade)
        }
    }

    @Test
    func decode_unknownThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Grade.self, #""student""#)
        }
    }

    @Test
    func description() {
        #expect(Instrument.Grade.possible.description == "possible")
        #expect(Instrument.Grade.professional.description == "professional")
        #expect(Instrument.Grade.amateur.description == "amateur")
    }

    @Test
    func encode() throws {
        #expect(try encodedJSON(Instrument.Grade.professional) == #""professional""#)
    }
}
