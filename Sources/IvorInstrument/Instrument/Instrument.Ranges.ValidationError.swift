// © 2026 John Gary Pusey (see LICENSE.md)

public import IvorTuning
public import XestiTools

extension Instrument.Ranges {

    // MARK: Public Nested Types

    /// An error thrown when a span or a set of ranges isn’t valid (see
    /// ``Instrument/Ranges/init(possible:professional:amateur:)``).
    public enum ValidationError {
        /// A span whose ends are at the same height but spelled differently, such as B♯3–C4:
        /// a single-pitch span has one spelling.
        case enharmonicEnds(lowest: Pitch, highest: Pitch)

        /// Text that isn’t a span, such as `"E3-C7"` or `"B♭1...B♭1"`.
        case invalidSpan(String)

        /// A span whose lowest pitch is higher than its highest.
        case invertedSpan(lowest: Pitch, highest: Pitch)

        /// A grade given with no spans.
        case noSpans(Instrument.Grade)

        /// A grade with a span outside every span of the next wider grade.
        case notNested(Instrument.Grade)

        /// A grade whose spans aren’t in ascending order with at least one semitone missing
        /// between each and the next; spans that touch or overlap must be written as one.
        case spansNotSeparated(Instrument.Grade)
    }
}

// MARK: - EnhancedError

extension Instrument.Ranges.ValidationError: EnhancedError {

    // MARK: Public Instance Properties

    /// The error category for this error.
    public var category: Category? {
        Category("IvorInstrument")
    }

    /// The human-readable message for this error.
    public var message: String {
        switch self {
        case let .enharmonicEnds(lowest, highest):
            "A span’s ends are the same pitch spelled two ways: \(Instrument.Ranges.Span.text(lowest))–\(Instrument.Ranges.Span.text(highest))"

        case let .invalidSpan(text):
            "Invalid span: \(text)"

        case let .invertedSpan(lowest, highest):
            "A span’s lowest pitch is above its highest: \(Instrument.Ranges.Span.text(lowest))–\(Instrument.Ranges.Span.text(highest))"

        case let .noSpans(grade):
            "The \(grade) range has no spans"

        case let .notNested(grade):
            "The \(grade) range isn’t within the next wider range"

        case let .spansNotSeparated(grade):
            "The \(grade) range’s spans must be in ascending order, with a gap between each"
        }
    }
}

// MARK: - Equatable

extension Instrument.Ranges.ValidationError: Equatable {
}

// MARK: - Sendable

extension Instrument.Ranges.ValidationError: Sendable {
}
