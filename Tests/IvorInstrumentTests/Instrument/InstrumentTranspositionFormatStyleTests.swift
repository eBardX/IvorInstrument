// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing

struct InstrumentTranspositionFormatStyleTests {
}

// MARK: -

extension InstrumentTranspositionFormatStyleTests {
    @Test
    func codable() throws {
        let style = Instrument.Transposition.FormatStyle(style: .descriptive,
                                                         locale: Locale(identifier: "fr_FR"))

        #expect(try codingRoundTrip(style) == style)
    }

    @Test(arguments: [("-M2", "Down a major 2nd"),
                      ("+P8", "Up an octave"),
                      ("+P15", "Up two octaves"),
                      ("-P22", "Down three octaves"),
                      ("+P29", "Up 4 octaves"),
                      ("-M21", "Down a major 21st"),
                      ("+AA4", "Up a doubly augmented 4th"),
                      ("-dd5", "Down a doubly diminished 5th"),
                      ("+AAA4", "Up a triply augmented 4th"),
                      ("-ddd5", "Down a triply diminished 5th"),
                      ("+AAAA4", "Up a quadruply augmented 4th"),
                      ("-dddd5", "Down a quadruply diminished 5th"),
                      ("-M9", "Down a major 9th"),
                      ("+P11", "Up a perfect 11th"),
                      ("-P12", "Down a perfect 12th"),
                      ("-M13", "Down a major 13th"),
                      ("+m3", "Up a minor 3rd"),
                      ("+A4", "Up an augmented 4th"),
                      ("+d5", "Up a diminished 5th"),
                      ("-P5", "Down a perfect 5th"),
                      ("+m7", "Up a minor 7th")])
    func format_descriptive(text: String,
                            expected: String) throws {
        let style = Instrument.Transposition.FormatStyle(style: .descriptive)

        #expect(try String(style.format(makeTransposition(text)).characters) == expected)
    }

    @Test
    func format_signed() throws {
        let style = Instrument.Transposition.FormatStyle(style: .signed)

        #expect(try String(style.format(makeTransposition("-M2")).characters) == "−M2")
        #expect(try String(style.format(makeTransposition("+P8")).characters) == "+P8")
    }

    @Test
    func formatted_descriptive() throws {
        let cases: [(String, String)] = [("-M2", "Down a major 2nd"),
                                         ("+P8", "Up an octave"),
                                         ("+P15", "Up two octaves"),
                                         ("-M9", "Down a major 9th"),
                                         ("+m3", "Up a minor 3rd"),
                                         ("+A4", "Up an augmented 4th"),
                                         ("-M13", "Down a major 13th"),
                                         ("-P5", "Down a perfect 5th"),
                                         ("+m7", "Up a minor 7th")]

        for (text, expected) in cases {
            let transposition = try makeTransposition(text)

            #expect(String(transposition.formatted(.descriptive).characters) == expected, "\(text)")
        }
    }

    @Test
    func formatted_signed() throws {
        #expect(try String(makeTransposition("-M2").formatted().characters) == "−M2")
        #expect(try String(makeTransposition("+P8").formatted(.signed).characters) == "+P8")
    }

    @Test
    func hashable() {
        let styles: Set<Instrument.Transposition.FormatStyle> = [.init(style: .signed),
                                                                 .init(style: .signed),
                                                                 .init(style: .descriptive)]

        #expect(styles.count == 2)
    }

    @Test
    func init_customValues() {
        let locale = Locale(identifier: "fr_FR")
        let style = Instrument.Transposition.FormatStyle(style: .descriptive,
                                                         locale: locale)

        #expect(style.style == .descriptive)
        #expect(style.locale == locale)
    }

    @Test
    func init_defaults() {
        let style = Instrument.Transposition.FormatStyle()

        #expect(style.style == .signed)
        #expect(style.locale == .autoupdatingCurrent)
    }
}
