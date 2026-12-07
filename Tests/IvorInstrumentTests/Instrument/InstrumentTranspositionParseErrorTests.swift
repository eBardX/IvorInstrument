// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentTranspositionParseErrorTests {
}

// MARK: -

extension InstrumentTranspositionParseErrorTests {
    @Test
    func category() {
        #expect(Instrument.Transposition.ParseError.empty.category != nil)
    }

    @Test
    func equality() {
        #expect(Instrument.Transposition.ParseError.unison("+P1") == .unison("+P1"))
        #expect(Instrument.Transposition.ParseError.unison("+P1") != .unison("+P8"))
        #expect(Instrument.Transposition.ParseError.missingSign("M2") != .invalidInterval("M2"))
    }

    @Test(arguments: [(Instrument.Transposition.ParseError.empty, "No transposition given"),
                      (.invalidInterval("+X2"), "Invalid transposition interval: +X2"),
                      (.missingSign("M2"), "A transposition needs a sign for its direction: M2"),
                      (.unison("+P1"), "A transposition can’t be a unison: +P1")])
    func message(error: Instrument.Transposition.ParseError,
                 message: String) {
        #expect(error.message == message)
    }
}
