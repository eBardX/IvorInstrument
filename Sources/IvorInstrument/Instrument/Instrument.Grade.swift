// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// How demanding a range is: what the instrument can play at all, or what a professional
    /// or an amateur player can be expected to play.
    ///
    /// The grades nest: an amateur range lies within the professional range, which lies
    /// within the possible range (see ``Instrument/Ranges``). A particular player’s range is
    /// expressed by narrowing a grade in a copy of the instrument, not by adding grades.
    ///
    /// `allCases` lists the grades from the widest to the narrowest.
    public enum Grade: String {

        /// What a capable amateur plays reliably.
        case amateur

        /// Everything the instrument can produce at all, in the hands of the right player,
        /// including specialist notes, extremes with limits (only loud, only soft or poorly in
        /// tune) and notes needing special technique.
        case possible

        /// What any competent professional plays reliably in ordinary writing, with good tone
        /// and intonation, at a range of dynamics and without special preparation.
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
