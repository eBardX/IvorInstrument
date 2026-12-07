// © 2026 John Gary Pusey (see LICENSE.md)

private import IvorTuning

extension InstrumentCatalog {

    // MARK: Public Type Methods

    /// Returns the catalog entry an imported instrument corresponds to, if exactly one does.
    ///
    /// Matching goes in three steps:
    ///
    /// 1. **Candidates.** With a sound ID that some entry carries, the entries carrying it.
    ///    Otherwise, the entries whose name or short name equals `name` once both are
    ///    normalized: case and diacritics ignored, a trailing part number (“1”, “2.”, “II”)
    ///    removed, “Bb”, “B-flat” and “B flat” read as “B♭” (likewise for other flats and
    ///    sharps), and the word “in” with its key optional, so “Clarinet” matches every
    ///    clarinet. Voices are never candidates by name, only by sound ID, since “Bass” or
    ///    “Tenor” on a track usually means an instrument.
    /// 2. **Transposition.** With a hint, only the candidates that agree with it.
    /// 3. **Ties.** If more than one candidate remains, the one marked primary (see
    ///    ``Entry/isPrimary``), if there is one.
    ///
    /// - Parameter name:           The instrument’s name in the file, or `nil` for none.
    /// - Parameter soundID:        The instrument’s sound ID in the file, or `nil` for none.
    /// - Parameter transposition:  What the file says about the instrument’s transposition, or
    ///                             `nil` if it says nothing.
    ///
    /// - Returns:  The matching entry, or `nil` if none matches or several match equally well.
    public static func match(name: String?,
                             soundID: Instrument.SoundID?,
                             transposition: TranspositionHint?) -> Entry? {
        var candidates = _candidates(name: name,
                                     soundID: soundID)

        if let transposition {
            candidates.removeAll { !_agrees($0, with: transposition) }
        }

        guard candidates.count > 1
        else { return candidates.first }

        let primaries = candidates.filter(\.isPrimary)

        return primaries.count == 1 ? primaries.first : nil
    }

    // MARK: Private Type Properties

    private static let middleC = Pitch(plain: "C4")!     // swiftlint:disable:this force_unwrapping

    private static let nameKeys: [(entry: Entry, keys: Set<String>)] = entries.compactMap { entry in
        guard entry.profile.family != .voice
        else { return nil }

        var keys: Set<String> = [NameNormalizer.normalized(entry.name),
                                 NameNormalizer.normalized(NameNormalizer.baseName(of: entry.name))]

        if let shortName = entry.shortName {
            keys.insert(NameNormalizer.normalized(shortName))
        }

        return (entry, keys)
    }

    // MARK: Private Type Methods

    private static func _agrees(_ entry: Entry,
                                with hint: TranspositionHint) -> Bool {
        let transposition = entry.profile.transposition

        switch hint {
        case let .exact(expected):
            return transposition == expected

        case let .pitchClass(pitchClass):
            let sounding = transposition.map { middleC.transposed(by: $0.interval) } ?? middleC

            return sounding?.pitchClass == pitchClass
        }
    }

    private static func _candidates(name: String?,
                                    soundID: Instrument.SoundID?) -> [Entry] {
        if let soundID {
            let bySound = entries.filter { $0.profile.soundID == soundID }

            if !bySound.isEmpty {
                return bySound
            }
        }

        guard let name
        else { return [] }

        let key = NameNormalizer.normalized(name)

        guard !key.isEmpty
        else { return [] }

        return nameKeys.filter { $0.keys.contains(key) }.map(\.entry)
    }
}
