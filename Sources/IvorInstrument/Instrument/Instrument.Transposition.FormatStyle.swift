// © 2026 John Gary Pusey (see LICENSE.md)

public import Foundation

private import IvorTuning

extension Instrument.Transposition {

    // MARK: Public Nested Types

    /// A format style that produces an attributed string representation of an
    /// ``Instrument/Transposition``.
    ///
    /// The text is English whatever the locale; an app shows its own localized text.
    public struct FormatStyle {

        // MARK: Public Initializers

        /// Creates a format style.
        ///
        /// - Parameter style:  The form of the text. Defaults to ``Style/signed``.
        /// - Parameter locale: The locale to use for formatting. Defaults to
        ///                     `.autoupdatingCurrent`.
        public init(style: Style = .signed,
                    locale: Locale = .autoupdatingCurrent) {
            self.locale = locale
            self.style = style
        }

        // MARK: Public Instance Properties

        /// The locale used for formatting.
        public let locale: Locale

        /// The form of the text.
        public let style: Style
    }
}

// MARK: -

extension Instrument.Transposition.FormatStyle {

    // MARK: Private Type Methods

    private static func _describe(_ interval: Interval) -> String {
        let size = interval.size.intValue

        if interval.quality == .perfect,
           size > 1,
           (size - 1).isMultiple(of: 7) {
            let octaves = (size - 1) / 7

            return switch octaves {
            case 1:
                "an octave"

            case 2:
                "two octaves"

            case 3:
                "three octaves"

            default:
                "\(octaves) octaves"
            }
        }

        let quality = _qualityName(interval.quality)
        let article = quality.hasPrefix("a") ? "an" : "a"

        return "\(article) \(quality) \(_ordinal(size))"
    }

    private static func _ordinal(_ number: Int) -> String {
        let suffix = switch (number % 10, number % 100) {
        case (_, 11...13):
            "th"

        case (1, _):
            "st"

        case (2, _):
            "nd"

        case (3, _):
            "rd"

        default:
            "th"
        }

        return "\(number)\(suffix)"
    }

    private static func _qualityName(_ quality: Interval.Quality) -> String {
        switch quality {
        case .augmented:
            "augmented"

        case .diminished:
            "diminished"

        case .doublyAugmented:
            "doubly augmented"

        case .doublyDiminished:
            "doubly diminished"

        case .major:
            "major"

        case .minor:
            "minor"

        case .perfect:
            "perfect"

        case .quadruplyAugmented:
            "quadruply augmented"

        case .quadruplyDiminished:
            "quadruply diminished"

        case .triplyAugmented:
            "triply augmented"

        case .triplyDiminished:
            "triply diminished"
        }
    }
}

// MARK: - FormatStyle

extension Instrument.Transposition.FormatStyle: FormatStyle {

    // MARK: Public Instance Methods

    /// Returns an attributed string representation of the given transposition.
    ///
    /// - Parameter value:  The transposition to format.
    ///
    /// - Returns:  An `AttributedString` in this format style’s ``style``.
    public func format(_ value: Instrument.Transposition) -> AttributedString {
        let ascending = value.interval.direction == .ascending

        switch style {
        case .descriptive:
            return AttributedString((ascending ? "Up " : "Down ") + Self._describe(value.interval.interval))

        case .signed:
            return AttributedString((ascending ? "+" : "−") + value.interval.interval.description)
        }
    }
}

// MARK: - Codable

extension Instrument.Transposition.FormatStyle: Codable {
}

// MARK: - Hashable

extension Instrument.Transposition.FormatStyle: Hashable {
}

// MARK: - Sendable

extension Instrument.Transposition.FormatStyle: Sendable {
}

// MARK: -

extension Instrument.Transposition {

    // MARK: Public Instance Methods

    /// Returns an attributed string representation of this transposition.
    ///
    /// - Parameter style:  The form of the text. Defaults to
    ///                     ``FormatStyle/Style/signed``.
    ///
    /// - Returns:  An `AttributedString` representation of this transposition.
    public func formatted(_ style: FormatStyle.Style = .signed) -> AttributedString {
        FormatStyle(style: style).format(self)
    }
}
