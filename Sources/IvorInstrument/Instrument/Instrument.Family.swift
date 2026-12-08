// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// A family of instruments, for grouping them in pickers and in score order.
    ///
    /// `allCases` lists the families in score order.
    public enum Family: String {

        /// Bowed string instruments.
        case bowedString

        /// Brass instruments.
        case brass

        /// Keyboard instruments, including the organ.
        case keyboard

        /// Pitched percussion instruments, such as the timpani and the mallet instruments.
        case percussion

        /// Plucked string instruments, including the harp and the guitars.
        case pluckedString

        /// Voices.
        case voice

        /// Woodwind instruments, including the saxophones.
        case woodwind
    }
}

// MARK: - CaseIterable

extension Instrument.Family: CaseIterable {

    // MARK: Public Type Properties

    /// Every family, in score order.
    public static let allCases: [Self] = [.woodwind,
                                          .brass,
                                          .percussion,
                                          .keyboard,
                                          .pluckedString,
                                          .bowedString,
                                          .voice]
}

// MARK: - Codable

extension Instrument.Family: Codable {
}

// MARK: - Hashable

extension Instrument.Family: Hashable {
}

// MARK: - Sendable

extension Instrument.Family: Sendable {
}
