// © 2026 John Gary Pusey (see LICENSE.md)

public import IvorTuning

//
// Written keys and pitches. A pitch is written by moving it from sounding pitch by the inverse
// of the transposition, and a key the same way. A written key the transposition takes to seven
// or more sharps or flats, more than the concert key has, is respelled 12 fifths toward none
// (D♭ major for C♯ major), and then so is each written pitch, by a diminished second, unless
// that would give it a double accidental. A concert key that's already that far out, and that
// the transposition doesn't make worse, is left as it is.
//
// The forward rule isn't one-to-one: a pitch whose respelling is skipped can land on another
// pitch's respelled form. Reading a written pitch back takes the respelled reading first, so
// the result always writes the same way and sounds the same, and is the same pitch except in
// that case, where an odd concert spelling comes back as the one in the key.
//
extension Instrument.Transposition {

    // MARK: Public Instance Methods

    /// Returns the concert key a part written in the given key is in.
    ///
    /// This undoes ``writtenKey(forConcert:)``. An atonal key is unchanged, and a custom key is
    /// transposed. For a diatonic key, it returns the concert key, with the same mode, that
    /// writes as it; where two do (concert B major and C♭ major are both written in D♭ major
    /// for a clarinet in B♭), the one with fewer sharps or flats.
    ///
    /// - Parameter key:    The written key.
    ///
    /// - Returns:  The concert key, or `nil` if it can’t be represented.
    public func concertKey(forWritten key: Key) -> Key? {
        switch key {
        case .atonal:
            return key

        case .custom:
            return key.transposed(by: interval)

        case .diatonic:
            guard let fifths = key.fifths,
                  let shift = _shiftInFifths()
            else { return nil }

            let plain = fifths - shift
            let candidates = [plain, plain - 12, plain + 12]
                .compactMap { Key.diatonic(fifths: $0, mode: key.mode) }
                .filter { writtenKey(forConcert: $0) == key }

            return candidates.min { abs($0.fifths ?? 0) < abs($1.fifths ?? 0) }
        }
    }

    /// Returns the pitch that writes as the given written pitch, in the given concert key.
    ///
    /// This undoes ``writtenPitch(forConcert:concertKey:)``. Where two concert pitches write the
    /// same way (one spelled outside the key, whose respelling was skipped because it would
    /// need a double accidental), it returns the one the key respells. A written pitch that no
    /// concert pitch writes as, such as E♯ in a written key of D♭ major, is simply moved by the
    /// transposition.
    ///
    /// - Parameter pitch:      The written pitch.
    /// - Parameter concertKey: The concert key in force, or `nil` for none.
    ///
    /// - Returns:  The concert pitch, or `nil` if it can’t be represented.
    public func concertPitch(forWritten pitch: Pitch,
                             concertKey: Key?) -> Pitch? {
        let plain = pitch.transposed(by: interval)

        guard let direction = _respelling(for: concertKey)?.direction
        else { return plain }

        if let unmoved = pitch.transposed(by: Self._diminishedSecond(direction == .ascending ? .descending : .ascending)),
           let candidate = unmoved.transposed(by: interval),
           writtenPitch(forConcert: candidate,
                        concertKey: concertKey) == pitch {
            return candidate
        }

        return plain
    }

    /// Returns the key a part in the given concert key is written in.
    ///
    /// An atonal key is unchanged, and a custom key is transposed. A diatonic key is transposed
    /// and keeps its mode; if that takes it to seven or more sharps or flats, more than the
    /// concert key has, it’s respelled 12 fifths toward none: concert B major for a clarinet in
    /// B♭ is written in D♭ major rather than C♯ major.
    ///
    /// - Parameter key:    The concert key.
    ///
    /// - Returns:  The written key, or `nil` if it can’t be represented.
    public func writtenKey(forConcert key: Key) -> Key? {
        switch key {
        case .atonal:
            key

        case .custom:
            key.transposed(by: inverse)

        case .diatonic:
            _respelling(for: key)?.key
        }
    }

    /// Returns the written form of the given concert pitch, in the given concert key.
    ///
    /// The pitch is moved by ``inverse``. If the written key is respelled (see
    /// ``writtenKey(forConcert:)``), the pitch is respelled with it by a diminished second (C♯
    /// as D♭), unless that would give it a double accidental.
    ///
    /// - Parameter pitch:      The concert (sounding) pitch.
    /// - Parameter concertKey: The concert key in force, or `nil` for none.
    ///
    /// - Returns:  The written pitch, or `nil` if it can’t be represented.
    public func writtenPitch(forConcert pitch: Pitch,
                             concertKey: Key?) -> Pitch? {
        guard let plain = pitch.transposed(by: inverse)
        else { return nil }

        guard let direction = _respelling(for: concertKey)?.direction,
              let respelled = plain.transposed(by: Self._diminishedSecond(direction)),
              !Self._isDouble(respelled.accidental)
        else { return plain }

        return respelled
    }

    // MARK: Private Type Properties

    private static let diminishedSecond = Interval(plain: "d2")!   // swiftlint:disable:this force_unwrapping

    //
    // Positions on the line of fifths, relative to C, of the natural letters.
    //
    private static let letterFifths: [Pitch.Letter: Int] = [.f: -1, .c: 0, .g: 1, .d: 2, .a: 3, .e: 4, .b: 5]

    // MARK: Private Type Methods

    private static func _diminishedSecond(_ direction: PitchDirection) -> DirectedInterval<Interval> {
        DirectedInterval(interval: diminishedSecond,
                         direction: direction)
    }

    private static func _fifths(of pitch: Pitch) -> Int? {
        letterFifths[pitch.letter].map { $0 + (7 * pitch.accidental.order) }
    }

    private static func _isDouble(_ accidental: Pitch.Accidental) -> Bool {
        accidental == .doubleFlat || accidental == .doubleSharp
    }

    // MARK: Private Instance Methods

    //
    // The written form of a diatonic key, and the direction to respell pitches in, if the key
    // was respelled: ascending (C♯ to D♭) from the sharp side, descending (C♭ to B) from the
    // flat side. `nil` for no key, a key that isn't diatonic, or one that can't be written.
    //
    private func _respelling(for key: Key?) -> (key: Key, direction: PitchDirection?)? {
        guard let key,
              let fifths = key.fifths,
              let shifted = _shiftInFifths().map({ fifths + $0 })
        else { return nil }

        guard abs(shifted) >= 7,
              abs(shifted) > abs(fifths)
        else { return Key.diatonic(fifths: shifted, mode: key.mode).map { ($0, nil) } }

        let respelled = shifted > 0 ? shifted - 12 : shifted + 12

        return Key.diatonic(fifths: respelled, mode: key.mode).map { ($0, shifted > 0 ? .ascending : .descending) }
    }

    //
    // How far the inverse moves a pitch along the line of fifths.
    //
    private func _shiftInFifths() -> Int? {
        guard let middleC = Pitch(plain: "C4"),
              let moved = middleC.transposed(by: inverse)
        else { return nil }

        return Self._fifths(of: moved)
    }
}
