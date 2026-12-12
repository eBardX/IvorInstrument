// © 2026 John Gary Pusey (see LICENSE.md)

public import XestiTools

extension Instrument.Transposition {

    // MARK: Public Nested Types

    /// An error thrown when a transposition can’t be parsed (see
    /// ``Instrument/Transposition/init(stringValue:)``).
    public enum ParseError {
        /// Text with nothing in it.
        case empty

        /// Text after the sign that isn’t an interval, such as `"+X2"`.
        case invalidInterval(String)

        /// Text that doesn’t start with `+`, `-` or `−`, such as `"M2"`.
        case missingSign(String)

        /// A unison, such as `"+P1"`: an instrument that sounds as written has no
        /// transposition.
        case unison(String)
    }
}

// MARK: - EnhancedError

extension Instrument.Transposition.ParseError: EnhancedError {

    // MARK: Public Instance Properties

    /// The error category for this error.
    public var category: Category? {
        Category("IvorInstrument")
    }

    /// The human-readable message for this error.
    public var message: String {
        switch self {
        case .empty:
            "No transposition given"

        case let .invalidInterval(text):
            "Invalid transposition interval: \(text)"

        case let .missingSign(text):
            "A transposition needs a sign for its direction: \(text)"

        case let .unison(text):
            "A transposition can’t be a unison: \(text)"
        }
    }
}

// MARK: - Equatable

extension Instrument.Transposition.ParseError: Equatable {
}

// MARK: - Sendable

extension Instrument.Transposition.ParseError: Sendable {
}
