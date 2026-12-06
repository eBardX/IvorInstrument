// © 2026 John Gary Pusey (see LICENSE.md)

public import XestiTools

extension Instrument {

    // MARK: Public Nested Types

    /// The ID of an ``InstrumentCatalog`` entry, such as `clarinet-in-b-flat`, represented as a
    /// validated string.
    ///
    /// A catalog ID is lowercase ASCII in kebab case: words of letters and digits, the first
    /// starting with a letter, joined by single hyphens, at most 40 characters in all. It’s the
    /// entry’s static member name in kebab case (``InstrumentCatalog/Entry/clarinetInBFlat`` is
    /// `clarinet-in-b-flat`), with no family prefix, and it never changes once an entry ships.
    public struct CatalogID {

        // MARK: Public Initializers

        /// Creates a catalog ID from a string value, returning `nil` if the string is invalid.
        ///
        /// - Parameter stringValue:    The catalog ID.
        public init?(stringValue: String) {
            guard Self.isValid(stringValue)
            else { return nil }

            self.stringValue = stringValue
        }

        // MARK: Public Instance Properties

        /// The string value of this catalog ID.
        public let stringValue: String
    }
}

// MARK: -

extension Instrument.CatalogID {

    // MARK: Public Type Properties

    /// The greatest number of characters in a catalog ID.
    public static let maximumLength = 40

    // MARK: Private Type Properties

    private nonisolated(unsafe) static let validPattern = /[a-z][a-z0-9]*(-[a-z0-9]+){0,}/
}

// MARK: - StringRepresentable

extension Instrument.CatalogID: StringRepresentable {

    // MARK: Public Type Methods

    /// Returns a Boolean value indicating whether the provided string value is a valid catalog
    /// ID.
    ///
    /// - Parameter stringValue:    The string value to check for validity.
    ///
    /// - Returns:  `true` if `stringValue` is lowercase kebab case of at most
    ///             ``maximumLength`` characters; `false` otherwise.
    public static func isValid(_ stringValue: String) -> Bool {
        stringValue.count <= maximumLength && stringValue.wholeMatch(of: validPattern) != nil
    }
}
