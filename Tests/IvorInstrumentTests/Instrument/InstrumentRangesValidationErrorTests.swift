// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentRangesValidationErrorTests {
}

// MARK: -

extension InstrumentRangesValidationErrorTests {
    @Test
    func category() {
        #expect(Instrument.Ranges.ValidationError.noSpans(.possible).category == Category("IvorInstrument"))
    }

    @Test(arguments: [(Instrument.Ranges.ValidationError.enharmonicEnds(lowest: pitch("B#3"), highest: pitch("C4")),
                       "A span’s ends are the same pitch spelled two ways: B♯3–C4"),
                      (.invalidSpan("E3-C7"), "Invalid span: E3-C7"),
                      (.invertedSpan(lowest: pitch("C7"), highest: pitch("E3")),
                       "A span’s lowest pitch is above its highest: C7–E3"),
                      (.noSpans(.possible), "The possible range has no spans"),
                      (.notNested(.amateur), "The amateur range isn’t within the next wider range"),
                      (.spansNotSeparated(.professional),
                       "The professional range’s spans must be in ascending order, with a gap between each")])
    func message(error: Instrument.Ranges.ValidationError,
                 message: String) {
        #expect(error.message == message)
    }
}
