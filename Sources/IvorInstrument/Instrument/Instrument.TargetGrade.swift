// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// The players a work or part is written for, which decides the range a note is checked
    /// against beyond the possible range.
    ///
    /// It’s a ``Grade`` other than ``Grade/possible``: what an instrument can play at all is
    /// always checked, so it can’t be a target.
    ///
    /// `allCases` lists the target grades from the widest to the narrowest.
    public enum TargetGrade: String {

        /// Amateur players.
        case amateur

        /// Professional players.
        case professional
    }
}

// MARK: -

extension Instrument.TargetGrade {

    // MARK: Public Instance Properties

    /// The grade of range this target grade checks against.
    public var grade: Instrument.Grade {
        switch self {
        case .amateur:
            .amateur

        case .professional:
            .professional
        }
    }
}

// MARK: - CaseIterable

extension Instrument.TargetGrade: CaseIterable {

    // MARK: Public Type Properties

    /// Every target grade, from the widest to the narrowest.
    public static let allCases: [Self] = [.professional,
                                          .amateur]
}

// MARK: - Codable

extension Instrument.TargetGrade: Codable {
}

// MARK: - CustomStringConvertible

extension Instrument.TargetGrade: CustomStringConvertible {

    // MARK: Public Instance Properties

    /// The English name of this target grade, such as “professional.”
    public var description: String {
        rawValue
    }
}

// MARK: - Hashable

extension Instrument.TargetGrade: Hashable {
}

// MARK: - Sendable

extension Instrument.TargetGrade: Sendable {
}
