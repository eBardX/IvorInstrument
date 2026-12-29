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
    func decode_invalidLibraryIDThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Origin.self, #"{"catalogID":"tuba","libraryID":"two words","snapshot":{}}"#)
        }
    }

    @Test
    func decode_neitherIDThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Origin.self, #"{"snapshot":{}}"#)
        }
    }

    @Test
    func encode() throws {
        let origin = Instrument.Origin(catalogID: "tuba",
                                       snapshot: Instrument.Profile(family: .brass))

        #expect(try encodedJSON(origin) == #"{"catalogID":"tuba","snapshot":{"family":"brass"}}"#)
    }

    @Test
    func encode_library() throws {
        let withCatalog = Instrument.Origin(libraryID: "library-1",
                                            catalogID: "tuba",
                                            snapshot: Instrument.Profile(family: .brass))
        let withoutCatalog = Instrument.Origin(libraryID: "library-1",
                                               catalogID: nil,
                                               snapshot: Instrument.Profile(family: .brass))

        #expect(try encodedJSON(withCatalog) == #"{"catalogID":"tuba","libraryID":"library-1","snapshot":{"family":"brass"}}"#)
        #expect(try encodedJSON(withoutCatalog) == #"{"libraryID":"library-1","snapshot":{"family":"brass"}}"#)
        #expect(try IvorInstrumentTests.codingRoundTrip(withCatalog) == withCatalog)
        #expect(try IvorInstrumentTests.codingRoundTrip(withoutCatalog) == withoutCatalog)
    }

    @Test
    func fromCatalog() throws {
        let entry = InstrumentCatalog.Entry.hornInF
        let origin = try #require(entry.instrument().origin)

        #expect(origin.catalogID == entry.catalogID)
        #expect(origin.snapshot == entry.profile)
    }

    @Test
    func inequality_libraryID() {
        let direct = Instrument.Origin(catalogID: "tuba",
                                       snapshot: Instrument.Profile(family: .brass))
        let viaLibrary = Instrument.Origin(libraryID: "library-1",
                                           catalogID: "tuba",
                                           snapshot: Instrument.Profile(family: .brass))

        #expect(direct != viaLibrary)
    }
}
