// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentOriginTests {
}

// MARK: -

extension InstrumentOriginTests {
    @Test
    func codingRoundTrip() throws {
        let origin = try #require(InstrumentCatalog.Entry.hornInF.instrument().origin)

        #expect(try IvorInstrumentTests.codingRoundTrip(origin) == origin)
    }

    @Test
    func decode_invalidCatalogIDThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Origin.self, #"{"catalogID":"Horn in F","snapshot":{}}"#)
        }
    }

    @Test
    func encode() throws {
        let origin = Instrument.Origin(catalogID: "tuba",
                                       snapshot: Instrument.Profile(family: .brass))

        #expect(try encodedJSON(origin) == #"{"catalogID":"tuba","snapshot":{"family":"brass"}}"#)
    }

    @Test
    func fromCatalog() throws {
        let entry = InstrumentCatalog.Entry.hornInF
        let origin = try #require(entry.instrument().origin)

        #expect(origin.catalogID == entry.catalogID)
        #expect(origin.snapshot == entry.profile)
    }
}
