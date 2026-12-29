// © 2026 John Gary Pusey (see LICENSE.md)

private import IvorTuning

extension InstrumentCatalog {

    // MARK: Public Type Methods

    /// Returns a Boolean value indicating whether a work’s instrument names look like those of
    /// a choir, so that ``match(names:soundID:transposition:isChoral:)`` may match its voices
    /// by name.
    ///
    /// The names look choral when at least two of them name different voices, such as
    /// “Soprano” and “Alto”, and none names an instrument other than a voice or a keyboard, the
    /// usual accompaniment.
    ///
    /// - Parameter names:  The names the work’s instruments or parts are given in the file.
    ///
    /// - Returns:  `true` if the names look choral; otherwise, `false`.
    public static func looksChoral(_ names: [String]) -> Bool {
        var voices: Set<Instrument.CatalogID> = []

        for name in names {
            let entries = _nameCandidates(name: name,
                                          allowsVoices: true)

            if entries.contains(where: { $0.profile.family != .voice && $0.profile.family != .keyboard }) {
                return false
            }

            voices.formUnion(entries.filter { $0.profile.family == .voice }.map(\.catalogID))
        }

        return voices.count > 1
    }

    /// Returns the catalog entry an imported instrument corresponds to, if exactly one does.
    ///
    /// Matching goes in three steps:
    ///
    /// 1. **Candidates.** With a sound ID that some entry carries, the entries carrying it;
    ///    failing that, the entries whose sound IDs refine it, so “brass.trumpet” gives both
    ///    trumpets. Where there are several, the first name in `names` that narrows them does
    ///    so, so “Trumpets in C” picks the trumpet in C. Without a sound ID that finds any,
    ///    the entries matching the first name in `names` that matches any: an entry’s name,
    ///    short name or one of its ``Entry/alternativeNames``, once both are normalized. Case
    ///    and diacritics are ignored, a trailing part number (“1”, “2.”, “II”) is removed,
    ///    “Bb”, “B-flat” and “B flat” are read as “B♭” (likewise for other flats and sharps),
    ///    and the word “in” with its key is optional, so “Clarinet” matches every clarinet.
    ///    Failing an exact match, a name is tried without anything in parentheses, as in
    ///    “Tpt. (V2k)”, and with its plurals made singular, as in “Clarinets in B♭”. Voices
    ///    are candidates by name only when the sound ID is a voice’s, such as “voice.vocals”,
    ///    or when the work looks choral (see ``looksChoral(_:)``), since “Bass” or “Tenor” on
    ///    a track usually means an instrument; and with a voice’s sound ID, only voices are.
    /// 2. **Transposition.** With a hint, only the candidates that agree with it.
    /// 3. **Ties.** If more than one candidate remains, the one marked primary (see
    ///    ``Entry/isPrimary``), if there is one.
    ///
    /// - Parameter names:          The names the file gives the instrument, most telling
    ///                             first, such as its instrument name and then its part
    ///                             name.
    /// - Parameter soundID:        The instrument’s sound ID in the file, or `nil` for none.
    /// - Parameter transposition:  What the file says about the instrument’s transposition, or
    ///                             `nil` if it says nothing.
    /// - Parameter isChoral:       Whether the work looks choral, which lets voices match by
    ///                             name. Defaults to `false`.
    ///
    /// - Returns:  The matching entry, or `nil` if none matches or several match equally well.
    public static func match(names: [String],
                             soundID: Instrument.SoundID?,
                             transposition: TranspositionHint?,
                             isChoral: Bool = false) -> Entry? {
        var candidates = _candidates(names: names,
                                     soundID: soundID,
                                     isChoral: isChoral)

        if let transposition {
            candidates.removeAll { !agrees($0.profile, with: transposition) }
        }

        guard candidates.count > 1
        else { return candidates.first }

        let primaries = candidates.filter(\.isPrimary)

        return primaries.count == 1 ? primaries.first : nil
    }

    // MARK: Internal Type Methods

    //
    // Whether an instrument transposes as `hint` says.
    //
    internal static func agrees(_ profile: Instrument.Profile,
                                with hint: TranspositionHint) -> Bool {
        let transposition = profile.transposition

        switch hint {
        case let .exact(expected):
            return transposition == expected

        case let .pitchClass(pitchClass):
            let sounding = transposition.map { middleC.transposed(by: $0.interval) } ?? middleC

            return sounding?.pitchClass == pitchClass
        }
    }

    //
    // Whether a sound ID is a voice's, "voice" itself or one under it.
    //
    internal static func isVoice(_ soundID: Instrument.SoundID) -> Bool {
        soundID.stringValue == voicePrefix || soundID.stringValue.hasPrefix(voicePrefix + ".")
    }

    // MARK: Private Type Properties

    private static let middleC = Pitch(plain: "C4")!     // swiftlint:disable:this force_unwrapping

    private static let nameKeys: [(entry: Entry, keys: Set<String>)] = entries.map { entry in
        var keys: Set<String> = [NameNormalizer.normalized(entry.name),
                                 NameNormalizer.normalized(NameNormalizer.baseName(of: entry.name))]

        if let shortName = entry.shortName {
            keys.insert(NameNormalizer.normalized(shortName))
        }

        for name in entry.alternativeNames {
            keys.insert(NameNormalizer.normalized(name))
        }

        return (entry, keys)
    }

    private static let voicePrefix = "voice"

    // MARK: Private Type Methods

    private static func _candidates(names: [String],
                                    soundID: Instrument.SoundID?,
                                    isChoral: Bool) -> [Entry] {
        let bySound = _soundCandidates(soundID)

        guard !bySound.isEmpty
        else {
            let isVoice = soundID.map(isVoice) ?? false

            for name in names {
                let byName = _nameCandidates(name: name,
                                             allowsVoices: isChoral || isVoice).filter { !isVoice || $0.profile.family == .voice }

                if !byName.isEmpty {
                    return byName
                }
            }

            return []
        }

        guard bySound.count > 1
        else { return bySound }

        for name in names {
            let byName = Set(_nameCandidates(name: name,
                                             allowsVoices: true).map(\.catalogID))
            let narrowed = bySound.filter { byName.contains($0.catalogID) }

            if !narrowed.isEmpty, narrowed.count < bySound.count {
                return narrowed
            }
        }

        return bySound
    }

    private static func _nameCandidates(name: String,
                                        allowsVoices: Bool) -> [Entry] {
        for key in NameNormalizer.keys(for: name) {
            let matches = nameKeys.filter { (allowsVoices || $0.entry.profile.family != .voice) && $0.keys.contains(key) }

            if !matches.isEmpty {
                return matches.map(\.entry)
            }
        }

        return []
    }

    //
    // The entries carrying a sound ID, or failing any, those whose sound IDs refine it.
    //
    private static func _soundCandidates(_ soundID: Instrument.SoundID?) -> [Entry] {
        guard let soundID
        else { return [] }

        let exact = entries.filter { $0.profile.soundID == soundID }

        guard exact.isEmpty
        else { return exact }

        let prefix = soundID.stringValue + "."

        return entries.filter { $0.profile.soundID?.stringValue.hasPrefix(prefix) ?? false }
    }
}
