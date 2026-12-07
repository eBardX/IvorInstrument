// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing

struct InstrumentTranspositionFormatStyleStyleTests {
}

// MARK: -

extension InstrumentTranspositionFormatStyleStyleTests {
    @Test(arguments: [Instrument.Transposition.FormatStyle.Style.descriptive,
                      .signed])
    func codable(style: Instrument.Transposition.FormatStyle.Style) throws {
        #expect(try codingRoundTrip(style) == style)
    }

    @Test
    func hashable() {
        let styles: Set<Instrument.Transposition.FormatStyle.Style> = [.descriptive,
                                                                       .signed,
                                                                       .signed]

        #expect(styles.count == 2)
    }
}
