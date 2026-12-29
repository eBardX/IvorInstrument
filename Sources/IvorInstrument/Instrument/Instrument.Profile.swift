// © 2026 John Gary Pusey (see LICENSE.md)

public import IvorTiming

extension Instrument {

    // MARK: Public Nested Types

    /// The facts about an instrument: everything in its definition except its name and short
    /// name.
    ///
    /// These are the fields that count when deciding whether a copy of a catalog or library entry
    /// has been edited, or whether the entry has changed since it was copied (see
    /// ``Instrument/isEdited`` and ``Instrument/PendingUpdate``). An empty profile describes an
    /// unconstrained instrument, such as ``Instrument/vanilla``.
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
        /// - Parameter maximumPolyphony:   The most notes one player can sound at once, or `nil`
        ///                             for no limit. Defaults to `nil`.
        /// - Parameter changeTime:     How long a player needs to put down another instrument
        ///                             and pick this one up, or `nil` for no time of its own.
        ///                             Defaults to `nil`.
        public init(family: Family? = nil,
                    soundID: SoundID? = nil,
                    defaultProgram: DefaultProgram? = nil,
                    transposition: Transposition? = nil,
                    ranges: Ranges? = nil,
                    clefs: [Clef] = [],
                    pedals: Set<Pedal> = Self.allPedals,
                    isPedalHarp: Bool = false,
                    harpPedalRules: HarpPedalRules? = nil,
                    maximumPolyphony: Polyphony? = nil,
                    changeTime: PositiveDuration<WallDuration>? = nil) {
            self.changeTime = changeTime
            self.clefs = clefs
            self.defaultProgram = defaultProgram
            self.family = family
            self.harpPedalRules = harpPedalRules
            self.isPedalHarp = isPedalHarp
            self.maximumPolyphony = maximumPolyphony
            self.pedals = pedals
            self.ranges = ranges
            self.soundID = soundID
            self.transposition = transposition
        }

        // MARK: Public Instance Properties

        /// How long a player needs to put down another instrument and pick this one up, or `nil`
        /// for no time of its own. No catalog entry sets it.
        public var changeTime: PositiveDuration<WallDuration>?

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

        /// The most notes one player can sound at once on the instrument, or `nil` for no limit,
        /// as an unconstrained instrument, an organ or a set of drums has.
        ///
        /// A wind instrument’s is 1. A bowed string’s is 2: a bow holds two strings, and chords
        /// of three or four are rolled across them. A pedal harp’s is the most strings its
        /// player plucks at once.
        public var maximumPolyphony: Polyphony?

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
            && maximumPolyphony == nil
            && changeTime == nil
    }

    // MARK: Public Instance Methods

    /// Returns the facts that differ between this profile and another.
    ///
    /// - Parameter other:  The profile to compare with.
    ///
    /// - Returns:  The fields whose values differ; empty if the profiles are equal.
    public func differingFields(from other: Self) -> Set<Field> {
        let differences: [(field: Field, differs: Bool)] = [(.changeTime, changeTime != other.changeTime),
                                                            (.clefs, clefs != other.clefs),
                                                            (.defaultProgram, defaultProgram != other.defaultProgram),
                                                            (.family, family != other.family),
                                                            (.harpPedalRules, harpPedalRules != other.harpPedalRules),
                                                            (.isPedalHarp, isPedalHarp != other.isPedalHarp),
                                                            (.maximumPolyphony, maximumPolyphony != other.maximumPolyphony),
                                                            (.pedals, pedals != other.pedals),
                                                            (.ranges, ranges != other.ranges),
                                                            (.soundID, soundID != other.soundID),
                                                            (.transposition, transposition != other.transposition)]

        return Set(differences.filter(\.differs).map(\.field))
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
                                                                forKey: .harpPedalRules),
                      maximumPolyphony: container.decodeIfPresent(Instrument.Polyphony.self,
                                                                  forKey: .maximumPolyphony),
                      changeTime: container.decodeIfPresent(PositiveDuration<WallDuration>.self,
                                                            forKey: .changeTime))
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

        try container.encodeIfPresent(maximumPolyphony,
                                      forKey: .maximumPolyphony)

        try container.encodeIfPresent(changeTime,
                                      forKey: .changeTime)
    }

    // MARK: Private Nested Types

    private enum CodingKeys: String, CodingKey {
        case changeTime
        case clefs
        case defaultProgram
        case family
        case harpPedalRules
        case isPedalHarp
        case maximumPolyphony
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
