// © 2026 John Gary Pusey (see LICENSE.md)

public import Foundation

extension Instrument.Ranges.Span {

    // MARK: Public Nested Types

    /// A format style that produces an attributed string representation of an
    /// ``Instrument/Ranges/Span``: its pitches joined by an en dash, such as “E3–C7,” or a
    /// single-pitch span’s pitch alone, such as “B♭1.”
    ///
    /// The text is the same whatever the locale.
    public struct FormatStyle {

        // MARK: Public Initializers

        /// Creates a format style.
        ///
        /// - Parameter locale: The locale to use for formatting. Defaults to
        ///                     `.autoupdatingCurrent`.
        public init(locale: Locale = .autoupdatingCurrent) {
            self.locale = locale
        }

        // MARK: Public Instance Properties

        /// The locale used for formatting.
        public let locale: Locale
    }
}

// MARK: - FormatStyle

extension Instrument.Ranges.Span.FormatStyle: FormatStyle {

    // MARK: Public Instance Methods

    /// Returns an attributed string representation of the given span.
    ///
    /// - Parameter value:  The span to format.
    ///
    /// - Returns:  An `AttributedString` such as “E3–C7” or “B♭1.”
    public func format(_ value: Instrument.Ranges.Span) -> AttributedString {
        let lowest = Instrument.Ranges.Span.text(value.lowest)

        guard !value.isSinglePitch
        else { return AttributedString(lowest) }

        return AttributedString(lowest + "–" + Instrument.Ranges.Span.text(value.highest))
    }
}

// MARK: - Codable

extension Instrument.Ranges.Span.FormatStyle: Codable {
}

// MARK: - Hashable

extension Instrument.Ranges.Span.FormatStyle: Hashable {
}

// MARK: - Sendable

extension Instrument.Ranges.Span.FormatStyle: Sendable {
}

// MARK: -

extension Instrument.Ranges.Span {

    // MARK: Public Instance Methods

    /// Returns an attributed string representation of this span, such as “E3–C7” or “B♭1.”
    ///
    /// - Returns:  An `AttributedString` representation of this span.
    public func formatted() -> AttributedString {
        FormatStyle().format(self)
    }
}
