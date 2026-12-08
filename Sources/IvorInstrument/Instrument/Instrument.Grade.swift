// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// How demanding a range is: what the instrument can play at all, or what a professional
    /// or an amateur player can be expected to play.
    ///
    /// The grades nest: an amateur range lies within the professional range, which lies
    /// within the possible range (see ``Instrument/Ranges``).
    ///
    /// `allCases` lists the grades from the widest to the narrowest.
    public enum Grade: String {

        /// What an amateur player can be expected to play.
        case amateur

        /// What the instrument can play at all.
        case possible

        /// What a professional player can be expected to play.
        case professional
    }
}

// MARK: - CaseIterable

extension Instrument.Grade: CaseIterable {

    // MARK: Public Type Properties

    /// Every grade, from the widest to the narrowest.
    public static let allCases: [Self] = [.possible,
                                          .professional,
                                          .amateur]
}

// MARK: - Codable

extension Instrument.Grade: Codable {
}

// MARK: - CustomStringConvertible

extension Instrument.Grade: CustomStringConvertible {

    // MARK: Public Instance Properties

    /// The English name of this grade, such as “professional.”
    public var description: String {
        rawValue
    }
}

// MARK: - Hashable

extension Instrument.Grade: Hashable {
}

// MARK: - Sendable

extension Instrument.Grade: Sendable {
}
