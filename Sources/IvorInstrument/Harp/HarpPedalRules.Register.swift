// © 2026 John Gary Pusey (see LICENSE.md)

extension HarpPedalRules {

    // MARK: Public Nested Types

    /// A stretch of a harp’s strings that ring for about as long as each other.
    ///
    /// The registers are Danielle Kuntz’s. Only the lowest can differ between harps (see
    /// ``HarpPedalRules/wireStringTop``); the limits of the others are fixed. They go by letter
    /// and octave, as strings do, so C♯4 is in the mid-low register, and D♭4, which sounds the
    /// same, in the mid.
    ///
    /// `allCases` lists the registers from the lowest up.
    public enum Register {

        /// The strings from D6 up, which ring for the shortest time.
        case high

        /// The strings from D4 to C6.
        case mid

        /// The strings above the wires, up to C4.
        case midLow

        /// The bass wire strings, which ring longest.
        case wire
    }
}

// MARK: - CaseIterable

extension HarpPedalRules.Register: CaseIterable {

    // MARK: Public Type Properties

    /// Every register, from the lowest up.
    public static let allCases: [Self] = [.wire,
                                          .midLow,
                                          .mid,
                                          .high]
}

// MARK: - Hashable

extension HarpPedalRules.Register: Hashable {
}

// MARK: - Sendable

extension HarpPedalRules.Register: Sendable {
}
