// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing

struct InstrumentRangesFormatStyleTests {
}

// MARK: -

extension InstrumentRangesFormatStyleTests {
    @Test
    func codingRoundTrip() throws {
        let style = Instrument.Ranges.FormatStyle(grade: .amateur,
                                                  locale: Locale(identifier: "en_US"))

        #expect(try IvorInstrumentTests.codingRoundTrip(style) == style)
    }

    @Test
    func format_eachGrade() throws {
        let ranges = try makeRanges("E1...B♭1, C2...F5 | E2...D5")

        #expect(String(ranges.formatted().characters) == "E1–B♭1, C2–F5")
        #expect(String(ranges.formatted(.professional).characters) == "E2–D5")
        #expect(String(ranges.formatted(.amateur).characters) == "E2–D5")
    }

    @Test
    func format_singlePitchSpan() throws {
        let ranges = try makeRanges("B♭1, E2...F5")

        #expect(String(Instrument.Ranges.FormatStyle().format(ranges).characters) == "B♭1, E2–F5")
    }

    @Test
    func init_defaults() {
        #expect(Instrument.Ranges.FormatStyle().grade == .possible)
    }
}
