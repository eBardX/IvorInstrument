// © 2026 John Gary Pusey (see LICENSE.md)

public import XestiTools

extension Instrument {

    // MARK: Public Nested Types

    /// The ID of a definition in the user’s own library of instruments, represented as a
    /// validated string.
    ///
    /// The library belongs to the app that keeps it, and so do its IDs: any unique, unchanging
    /// string of at most 40 printable ASCII characters, with no spaces, will do.
    public struct LibraryID {

        // MARK: Public Initializers

        /// Creates a library ID from a string value, returning `nil` if the string is invalid.
        ///
        /// - Parameter stringValue:    The library ID.
        public init?(stringValue: String) {
            guard Self.isValid(stringValue)
            else { return nil }

            self.stringValue = stringValue
        }

        // MARK: Public Instance Properties

        /// The string value of this library ID.
        public let stringValue: String
    }
}

// MARK: -

extension Instrument.LibraryID {

    // MARK: Public Type Properties

    /// The greatest number of characters in a library ID.
    public static let maximumLength = 40

    // MARK: Private Type Properties

    private nonisolated(unsafe) static let validPattern = /[!-~]+/
}

// MARK: - StringRepresentable

extension Instrument.LibraryID: StringRepresentable {

    // MARK: Public Type Methods

    /// Returns a Boolean value indicating whether the provided string value is a valid library
    /// ID.
    ///
    /// - Parameter stringValue:    The string value to check for validity.
    ///
    /// - Returns:  `true` if `stringValue` is 1 to ``maximumLength`` printable ASCII characters
    ///             with no spaces; `false` otherwise.
    public static func isValid(_ stringValue: String) -> Bool {
        stringValue.count <= maximumLength && stringValue.wholeMatch(of: validPattern) != nil
    }
}
