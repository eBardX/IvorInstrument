// © 2026 John Gary Pusey (see LICENSE.md)

public import XestiTools

extension Instrument {

    // MARK: Public Nested Types

    /// A MusicXML standard sound ID, such as `wind.reed.clarinet.bflat`, represented as a
    /// validated string.
    ///
    /// Only the form is checked: dot-separated segments of lowercase ASCII letters and digits,
    /// with single hyphens between words. Whether the ID is one of MusicXML’s standard sounds
    /// isn’t.
    public struct SoundID {

        // MARK: Public Initializers

        /// Creates a sound ID from a string value, returning `nil` if the string is invalid.
        ///
        /// - Parameter stringValue:    The sound ID.
        public init?(stringValue: String) {
            guard Self.isValid(stringValue)
            else { return nil }

            self.stringValue = stringValue
        }

        // MARK: Public Instance Properties

        /// The string value of this sound ID.
        public let stringValue: String
    }
}

// MARK: -

extension Instrument.SoundID {

    // MARK: Private Type Properties

    private nonisolated(unsafe) static let validPattern = /[a-z0-9]+(-[a-z0-9]+)*(\.[a-z0-9]+(-[a-z0-9]+)*){0,}/
}

// MARK: - StringRepresentable

extension Instrument.SoundID: StringRepresentable {

    // MARK: Public Type Methods

    /// Returns a Boolean value indicating whether the provided string value is a valid sound ID.
    ///
    /// - Parameter stringValue:    The string value to check for validity.
    ///
    /// - Returns:  `true` if `stringValue` has the form of a sound ID; `false` otherwise.
    public static func isValid(_ stringValue: String) -> Bool {
        stringValue.wholeMatch(of: validPattern) != nil
    }
}
