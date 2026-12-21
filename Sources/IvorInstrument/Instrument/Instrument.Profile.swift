// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// The facts about an instrument: everything in its definition except its name and short
    /// name.
    ///
    /// These are the fields that count when deciding whether a copy of a catalog entry has been
    /// edited, or whether the catalog entry has changed since it was copied (see
    /// ``Instrument/isEdited`` and ``InstrumentCatalog/hasChanged(_:)``). An empty profile
    /// describes an unconstrained instrument, such as ``Instrument/vanilla``.
    public struct Profile {

        // MARK: Public Initializers

        /// Creates a profile.
        ///
        /// - Parameter family:         The family the instrument belongs to, or `nil` for none.
        ///                             Defaults to `nil`.
        /// - Parameter soundID:        The MusicXML standard sound the instrument corresponds
        ///                             to, or `nil` for none. Defaults to `nil`.
        /// - Parameter defaultProgram: The General MIDI program the instrument sounds as when
        ///                             nothing else assigns it a sound, or `nil` for none.
        ///                             Defaults to `nil`.
        /// - Parameter transposition:  The interval the instrument sounds from its written
        ///                             pitch, or `nil` if it sounds as written. Defaults to
        ///                             `nil`.
        /// - Parameter ranges:         The written pitches the instrument can play, or `nil`
        ///                             for no range. Defaults to `nil`.
        /// - Parameter clefs:          The clefs the instrument’s music is written in, most
        ///                             preferred first, with none twice; empty if none is
        ///                             known. Defaults to empty.
        /// - Parameter pedals:         The pedals and footswitches the instrument has. Defaults
        ///                             to all of them, as an unconstrained instrument has.
        /// - Parameter isPedalHarp:    Whether the instrument is a pedal harp. Defaults to
        ///                             `false`.
        /// - Parameter harpPedalRules: The thresholds a pedal harp’s pedaling is checked
        ///                             against, or `nil` for the defaults. Defaults to `nil`.
        public init(family: Family? = nil,
                    soundID: SoundID? = nil,
                    defaultProgram: DefaultProgram? = nil,
                    transposition: Transposition? = nil,
                    ranges: Ranges? = nil,
                    clefs: [Clef] = [],
                    pedals: Set<Pedal> = Self.allPedals,
                    isPedalHarp: Bool = false,
                    harpPedalRules: HarpPedalRules? = nil) {
            self.clefs = clefs
            self.defaultProgram = defaultProgram
            self.family = family
            self.harpPedalRules = harpPedalRules
            self.isPedalHarp = isPedalHarp
            self.pedals = pedals
            self.ranges = ranges
            self.soundID = soundID
            self.transposition = transposition
        }

        // MARK: Public Instance Properties

        /// The clefs the instrument’s music is written in, most preferred first, with none
        /// twice; empty if none is known.
        ///
        /// A viola’s are alto and treble, say, and a cello’s bass, tenor and treble. A score
        /// export gives each staff the first that suits its notes (and a piano’s or harp’s
        /// second staff the second clef, if it suits).
        public var clefs: [Clef]

        /// The General MIDI program the instrument sounds as when nothing else assigns it a
        /// sound, or `nil` for none.
        public var defaultProgram: DefaultProgram?

        /// The family the instrument belongs to, or `nil` for none.
        public var family: Family?

        /// The thresholds a pedal harp’s pedaling is checked against and the pedaler weighs, or
        /// `nil` for the defaults (see ``HarpPedalRules``). Harps differ: a smaller pedal harp,
        /// say, or one with a different wire register. Only a pedal harp’s rules are consulted.
        public var harpPedalRules: HarpPedalRules?

        /// A Boolean value indicating whether the instrument is a pedal harp, whose strings are
        /// set by pedals (see ``HarpPedals``).
        public var isPedalHarp: Bool

        /// The pedals and footswitches the instrument has: a piano’s sustain, sostenuto and soft
        /// pedals, say, or a vibraphone’s sustain, or none for a flute.
        ///
        /// It guides how a part’s pedals are shown, and a pedal entry on an instrument without
        /// that pedal is a playability notice; it never stops a part from carrying any pedal. A
        /// harp’s pedals aren’t among these (see ``isPedalHarp``).
        public var pedals: Set<Pedal>

        /// The written pitches the instrument can play, in three grades, or `nil` for no range,
        /// as an unconstrained instrument has.
        public var ranges: Ranges?

        /// The MusicXML standard sound the instrument corresponds to, or `nil` for none.
        public var soundID: SoundID?

        /// The interval the instrument sounds from its written pitch, or `nil` if it sounds as
        /// written.
        public var transposition: Transposition?
    }
}

// MARK: -

extension Instrument.Profile {

    // MARK: Public Type Properties

    /// Every pedal and footswitch: the ``pedals`` of an unconstrained instrument.
    public static let allPedals = Set(Pedal.allCases)

    // MARK: Public Instance Properties

    /// A Boolean value indicating whether this profile holds no facts at all, as an
    /// unconstrained instrument’s does.
    public var isEmpty: Bool {
        defaultProgram == nil
            && family == nil
            && soundID == nil
            && transposition == nil
            && ranges == nil
            && clefs.isEmpty
            && pedals == Self.allPedals
            && !isPedalHarp
            && harpPedalRules == nil
    }

    // MARK: Public Instance Methods

    /// Returns the facts that differ between this profile and another.
    ///
    /// - Parameter other:  The profile to compare with.
    ///
    /// - Returns:  The fields whose values differ; empty if the profiles are equal.
    public func differingFields(from other: Self) -> Set<Field> {
        var fields: Set<Field> = []

        if defaultProgram != other.defaultProgram {
            fields.insert(.defaultProgram)
        }

        if family != other.family {
            fields.insert(.family)
        }

        if soundID != other.soundID {
            fields.insert(.soundID)
        }

        if transposition != other.transposition {
            fields.insert(.transposition)
        }

        if ranges != other.ranges {
            fields.insert(.ranges)
        }

        if clefs != other.clefs {
            fields.insert(.clefs)
        }

        if pedals != other.pedals {
            fields.insert(.pedals)
        }

        if isPedalHarp != other.isPedalHarp {
            fields.insert(.isPedalHarp)
        }

        if harpPedalRules != other.harpPedalRules {
            fields.insert(.harpPedalRules)
        }

        return fields
    }
}

// MARK: - Codable

extension Instrument.Profile: Codable {

    // MARK: Public Initializers

    /// Creates a profile by decoding from the provided decoder.
    ///
    /// - Parameter decoder:    The decoder to read from.
    ///
    /// - Throws:   `DecodingError` if the encoded data is invalid or corrupted.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        try self.init(family: container.decodeIfPresent(Instrument.Family.self,
                                                        forKey: .family),
                      soundID: container.decodeIfPresent(Instrument.SoundID.self,
                                                         forKey: .soundID),
                      defaultProgram: container.decodeIfPresent(Instrument.DefaultProgram.self,
                                                                forKey: .defaultProgram),
                      transposition: container.decodeIfPresent(Instrument.Transposition.self,
                                                               forKey: .transposition),
                      ranges: container.decodeIfPresent(Instrument.Ranges.self,
                                                        forKey: .ranges),
                      clefs: container.decodeIfPresent([Instrument.Clef].self,
                                                       forKey: .clefs) ?? [],
                      pedals: container.decodeIfPresent(Set<Pedal>.self,
                                                        forKey: .pedals) ?? Self.allPedals,
                      isPedalHarp: container.decodeIfPresent(Bool.self,
                                                             forKey: .isPedalHarp) ?? false,
                      harpPedalRules: container.decodeIfPresent(HarpPedalRules.self,
                                                                forKey: .harpPedalRules))
    }

    // MARK: Public Instance Methods

    /// Encodes this profile into the provided encoder, leaving out the facts it doesn’t hold.
    ///
    /// Clefs are left out when none is known.
    ///
    /// Pedals are left out when the instrument has all of them, and otherwise encoded in the
    /// order of `Pedal.allCases`, so equal profiles encode the same.
    ///
    /// - Parameter encoder:    The encoder to write to.
    ///
    /// - Throws:   `EncodingError` if the value cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        //
        // Maintain order:
        //
        try container.encodeIfPresent(family,
                                      forKey: .family)

        try container.encodeIfPresent(soundID,
                                      forKey: .soundID)

        try container.encodeIfPresent(defaultProgram,
                                      forKey: .defaultProgram)

        try container.encodeIfPresent(transposition,
                                      forKey: .transposition)

        try container.encodeIfPresent(ranges,
                                      forKey: .ranges)

        if !clefs.isEmpty {
            try container.encode(clefs,
                                 forKey: .clefs)
        }

        if pedals != Self.allPedals {
            try container.encode(Pedal.allCases.filter { pedals.contains($0) },
                                 forKey: .pedals)
        }

        if isPedalHarp {
            try container.encode(isPedalHarp,
                                 forKey: .isPedalHarp)
        }

        try container.encodeIfPresent(harpPedalRules,
                                      forKey: .harpPedalRules)
    }

    // MARK: Private Nested Types

    private enum CodingKeys: String, CodingKey {
        case clefs
        case defaultProgram
        case family
        case harpPedalRules
        case isPedalHarp
        case pedals
        case ranges
        case soundID
        case transposition
    }
}

// MARK: - Hashable

extension Instrument.Profile: Hashable {
}

// MARK: - Sendable

extension Instrument.Profile: Sendable {
}
