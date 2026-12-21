// © 2026 John Gary Pusey (see LICENSE.md)

public import IvorTuning

extension Instrument {

    // MARK: Public Nested Types

    /// A clef an instrument’s music is written in.
    ///
    /// The raw values are the names Ivor gives these clefs wherever it stores them.
    public enum Clef: String {

        /// The alto clef: a C clef on the middle line, as the viola reads.
        case alto

        /// The bass clef: an F clef on the fourth line.
        case bass

        /// The neutral clef of unpitched percussion. Its lines are placed as the treble
        /// clef’s.
        case percussion

        /// The tenor clef: a C clef on the fourth line, as a cello, bassoon or trombone reads
        /// in its higher register.
        case tenor

        /// The treble clef: a G clef on the second line.
        case treble

        /// The treble clef with an 8 below it, read an octave lower than the treble clef, as a
        /// tenor voice reads.
        case treble8vb
    }
}

// MARK: -

extension Instrument.Clef {

    // MARK: Public Instance Methods

    /// Returns where a pitch sits on a staff with this clef, in diatonic steps above the
    /// bottom line.
    ///
    /// The bottom line is 0 and the top line 8; a pitch below or above the staff is negative or
    /// above 8, each ledger line two steps further out. The pitch’s letter and octave alone
    /// decide its place, so B♯3 sits a step below C4.
    ///
    /// - Parameter pitch:  The pitch, as it’s written on the staff.
    ///
    /// - Returns:  The pitch’s place on the staff.
    public func staffPosition(of pitch: Pitch) -> Int {
        Self._diatonicIndex(of: pitch) - bottomLineIndex
    }

    // MARK: Private Type Methods

    private static func _diatonicIndex(of pitch: Pitch) -> Int {
        let letterIndex = switch pitch.letter {
        case .a:
            5

        case .b:
            6

        case .c:
            0

        case .d:
            1

        case .e:
            2

        case .f:
            3

        case .g:
            4
        }

        return (7 * pitch.octave.intValue) + letterIndex
    }

    // MARK: Private Instance Properties

    //
    // The diatonic index (seven per octave, from C0) of the bottom line's pitch.
    //
    private var bottomLineIndex: Int {
        switch self {
        case .alto:
            24  // F3

        case .bass:
            18  // G2

        case .percussion,
             .treble:
            30  // E4

        case .tenor:
            22  // D3

        case .treble8vb:
            23  // E3
        }
    }
}

// MARK: - CaseIterable

extension Instrument.Clef: CaseIterable {

    // MARK: Public Type Properties

    /// Every clef, from the highest-reading to the lowest, with percussion last.
    public static let allCases: [Self] = [.treble,
                                          .treble8vb,
                                          .alto,
                                          .tenor,
                                          .bass,
                                          .percussion]
}

// MARK: - Codable

extension Instrument.Clef: Codable {
}

// MARK: - Hashable

extension Instrument.Clef: Hashable {
}

// MARK: - Sendable

extension Instrument.Clef: Sendable {
}
