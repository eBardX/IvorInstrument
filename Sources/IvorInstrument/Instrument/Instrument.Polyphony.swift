// © 2026 John Gary Pusey (see LICENSE.md)

public import XestiTools

extension Instrument {

    // MARK: Public Nested Types

    /// The most notes one player can sound at once on an instrument, as an unsigned integer of
    /// at least `1`: 1 for a flute, 2 for a violin, 10 for a piano.
    public struct Polyphony {

        // MARK: Public Initializers

        /// Creates a polyphony from an unsigned integer value, returning `nil` if the value is
        /// out of range.
        ///
        /// - Parameter uintValue:  An unsigned integer at least `1`.
        public init?(uintValue: UInt) {
            guard Self.isValid(uintValue)
            else { return nil }

            self.uintValue = uintValue
        }

        // MARK: Public Instance Properties

        /// The unsigned integer value of this polyphony, at least `1`.
        public let uintValue: UInt
    }
}

// MARK: -

extension Instrument.Polyphony {

    // MARK: Public Type Methods

    /// Returns a Boolean value indicating whether the given unsigned integer is a valid
    /// polyphony.
    ///
    /// - Parameter uintValue:  The unsigned integer to validate.
    ///
    /// - Returns:  `true` if `uintValue` is at least `1`; otherwise, `false`.
    public static func isValid(_ uintValue: UInt) -> Bool {
        uintValue >= 1
    }
}

// MARK: - UIntRepresentable

extension Instrument.Polyphony: UIntRepresentable {
}
