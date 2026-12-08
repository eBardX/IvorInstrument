// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing

struct InstrumentRangesSpanFormatStyleTests {
}

// MARK: -

extension InstrumentRangesSpanFormatStyleTests {
    @Test
    func codingRoundTrip() throws {
        let style = Instrument.Ranges.Span.FormatStyle(locale: Locale(identifier: "en_US"))

        #expect(try IvorInstrumentTests.codingRoundTrip(style) == style)
    }

    @Test
    func format() throws {
        #expect(try String(span("E3...C7").formatted().characters) == "E3–C7")
        #expect(try String(span("B♭1").formatted().characters) == "B♭1")
        #expect(try String(Instrument.Ranges.Span.FormatStyle().format(span("F♯2...C6")).characters) == "F♯2–C6")
    }
}
