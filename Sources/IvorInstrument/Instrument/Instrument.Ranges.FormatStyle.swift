// © 2026 John Gary Pusey (see LICENSE.md)

public import Foundation

extension Instrument.Ranges {

    // MARK: Public Nested Types

    /// A format style that produces an attributed string representation of one grade of an
    /// ``Instrument/Ranges``: its spans, such as “E3–C7” or “B♭1, E2–F5.”
    ///
    /// A single-pitch span is shown as its pitch alone. The text is the same whatever the
    /// locale; an app shows its own localized text around it.
    public struct FormatStyle {

        // MARK: Public Initializers

        /// Creates a format style.
        ///
        /// - Parameter grade:  The grade to show, falling back as
        ///                     ``Instrument/Ranges/spans(for:)`` does. Defaults to
        ///                     ``Instrument/Grade/possible``.
        /// - Parameter locale: The locale to use for formatting. Defaults to
        ///                     `.autoupdatingCurrent`.
        public init(grade: Instrument.Grade = .possible,
                    locale: Locale = .autoupdatingCurrent) {
            self.grade = grade
            self.locale = locale
        }

        // MARK: Public Instance Properties

        /// The grade shown.
        public let grade: Instrument.Grade

        /// The locale used for formatting.
        public let locale: Locale
    }
}

// MARK: - FormatStyle

extension Instrument.Ranges.FormatStyle: FormatStyle {

    // MARK: Public Instance Methods

    /// Returns an attributed string representation of the given ranges’ spans for this format
    /// style’s ``grade``.
    ///
    /// - Parameter value:  The ranges to format.
    ///
    /// - Returns:  An `AttributedString` listing the spans, separated by commas.
    public func format(_ value: Instrument.Ranges) -> AttributedString {
        let spanStyle = Instrument.Ranges.Span.FormatStyle(locale: locale)

        return AttributedString(value.spans(for: grade)
            .map { String(spanStyle.format($0).characters) }
            .joined(separator: ", "))
    }
}

// MARK: - Codable

extension Instrument.Ranges.FormatStyle: Codable {
}

// MARK: - Hashable

extension Instrument.Ranges.FormatStyle: Hashable {
}

// MARK: - Sendable

extension Instrument.Ranges.FormatStyle: Sendable {
}

// MARK: -

extension Instrument.Ranges {

    // MARK: Public Instance Methods

    /// Returns an attributed string representation of these ranges’ spans for the given grade.
    ///
    /// - Parameter grade:  The grade to show. Defaults to ``Instrument/Grade/possible``.
    ///
    /// - Returns:  An `AttributedString` listing the spans, such as “E1–B♭1, C2–F5.”
    public func formatted(_ grade: Instrument.Grade = .possible) -> AttributedString {
        FormatStyle(grade: grade).format(self)
    }
}
