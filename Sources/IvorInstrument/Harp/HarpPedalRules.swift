// © 2026 John Gary Pusey (see LICENSE.md)

public import IvorTiming
public import IvorTuning

private import XestiTools

/// The thresholds the harp pedal checks use: how long pedal changes take, and how long the strings
/// ring, the bass wire strings longest.
///
/// The default times come from Kondonassis, *The Composer’s Guide to Writing Well for the Modern
/// Harp*, which gives its timing rules in beats at ♩ = 60, and so in seconds. The exceptions are
/// the ring times of the gut and nylon strings, ``midLowRingTime``, ``midRingTime`` and
/// ``highRingTime``: the book gives none, so their defaults are estimates. The default
/// ``wireStringTop`` comes from harp string charts. Players and harps differ, so each threshold
/// can be changed, and a pedal harp’s definition can carry its own (see
/// ``Instrument/Profile/harpPedalRules``).
public struct HarpPedalRules {

    // MARK: Public Initializers

    /// Creates harp pedal rules with the given thresholds.
    ///
    /// - Parameter changeTime:     The least time between two changes by one foot. Defaults to
    ///                             3 seconds.
    /// - Parameter samePedalTime:  The least time between two changes by one foot that each
    ///                             move only the same pedal, in place of `changeTime`. Defaults
    ///                             to 1 second.
    /// - Parameter midLowRingTime: How long a string above `wireStringTop`, up to C4, rings
    ///                             after it’s played, during which its letter’s pedal shouldn’t
    ///                             move. Defaults to 4 seconds.
    /// - Parameter midRingTime:    The same for a string from D4 to C6. Defaults to 2 seconds.
    /// - Parameter highRingTime:   The same for a string from D6 up. Defaults to 1 second.
    /// - Parameter wireRingTime:   How long a bass wire string rings after it’s played, during
    ///                             which its letter’s pedal shouldn’t move. Defaults to 11
    ///                             seconds.
    /// - Parameter wireStringTop:  The highest bass wire string. Defaults to G2.
    public init(changeTime: PositiveDuration<WallDuration> = Self.defaultChangeTime,
                samePedalTime: PositiveDuration<WallDuration> = Self.defaultSamePedalTime,
                midLowRingTime: PositiveDuration<WallDuration> = Self.defaultMidLowRingTime,
                midRingTime: PositiveDuration<WallDuration> = Self.defaultMidRingTime,
                highRingTime: PositiveDuration<WallDuration> = Self.defaultHighRingTime,
                wireRingTime: PositiveDuration<WallDuration> = Self.defaultWireRingTime,
                wireStringTop: Pitch = Self.defaultWireStringTop) {
        self.changeTime = changeTime
        self.highRingTime = highRingTime
        self.midLowRingTime = midLowRingTime
        self.midRingTime = midRingTime
        self.samePedalTime = samePedalTime
        self.wireRingTime = wireRingTime
        self.wireStringTop = wireStringTop
    }

    // MARK: Public Instance Properties

    /// The least time between two changes by one foot. A change sooner than this after the same
    /// foot’s previous change is a warning.
    public var changeTime: PositiveDuration<WallDuration>

    /// How long a string in the high register, from D6 up, rings after it’s played (see
    /// ``midLowRingTime``).
    public var highRingTime: PositiveDuration<WallDuration>

    /// How long a gut string in the mid-low register, above ``wireStringTop`` and up to C4, rings
    /// after it’s played. Moving its letter’s pedal sooner than this after its last attack is a
    /// warning, unless the string is replayed at the change. Shorter than ``wireRingTime``: gut
    /// and nylon strings die away sooner, the higher the sooner, and a pedal moved under one
    /// bends its pitch rather than buzzing.
    public var midLowRingTime: PositiveDuration<WallDuration>

    /// How long a string in the mid register, from D4 to C6, rings after it’s played (see
    /// ``midLowRingTime``).
    public var midRingTime: PositiveDuration<WallDuration>

    /// The least time between two changes by one foot that each move only the same pedal, in
    /// place of ``changeTime``: the foot is already on that pedal.
    public var samePedalTime: PositiveDuration<WallDuration>

    /// How long a bass wire string rings after it’s played. Moving its letter’s pedal sooner
    /// than this after its last attack is a warning, unless the string is replayed at the
    /// change.
    public var wireRingTime: PositiveDuration<WallDuration>

    /// The highest bass wire string, by letter and octave as spelled. A string is identified
    /// by its letter and octave, so only those of this pitch count; its accidental doesn’t.
    public var wireStringTop: Pitch
}

// MARK: -

extension HarpPedalRules {

    // MARK: Public Type Properties

    /// The default least time between two changes by one foot: 3 seconds.
    public static let defaultChangeTime = Self._seconds(3)

    /// The default time a string from D6 up rings: 1 second, an estimate.
    public static let defaultHighRingTime = Self._seconds(1)

    /// The default time a string above the wires, up to C4, rings: 4 seconds, an estimate.
    public static let defaultMidLowRingTime = Self._seconds(4)

    /// The default time a string from D4 to C6 rings: 2 seconds, an estimate.
    public static let defaultMidRingTime = Self._seconds(2)

    /// The default least time between two changes by one foot that each move only the same
    /// pedal: 1 second.
    public static let defaultSamePedalTime = Self._seconds(1)

    /// The default time a bass wire string rings: 11 seconds, the 3 between any two changes and the
    /// 8 more that the book asks for. The string can sound for longer.
    public static let defaultWireRingTime = Self._seconds(11)

    /// The default highest bass wire string: G2, as harps are commonly strung.
    public static let defaultWireStringTop = Pitch.g2

    // MARK: Public Instance Methods

    /// Returns the register a string is in.
    ///
    /// The bass wire strings come first: if ``wireStringTop`` is above another register’s limit,
    /// the strings up to it are still wire.
    ///
    /// - Parameter string: The string.
    ///
    /// - Returns:  The register `string` is in.
    public func register(of string: HarpString) -> Register {
        if string <= HarpString(wireStringTop) {
            .wire
        } else if string <= Self.midLowStringTop {
            .midLow
        } else if string <= Self.midStringTop {
            .mid
        } else {
            .high
        }
    }

    /// Returns how long the strings in a register ring after they’re played.
    ///
    /// - Parameter register:   The register.
    ///
    /// - Returns:  ``wireRingTime``, ``midLowRingTime``, ``midRingTime`` or ``highRingTime``.
    public func ringTime(in register: Register) -> PositiveDuration<WallDuration> {
        switch register {
        case .high:
            highRingTime

        case .mid:
            midRingTime

        case .midLow:
            midLowRingTime

        case .wire:
            wireRingTime
        }
    }

    /// Returns how long a string rings after it’s played.
    ///
    /// - Parameter string: The string.
    ///
    /// - Returns:  The ring time of the register `string` is in (see ``register(of:)``).
    public func ringTime(of string: HarpString) -> PositiveDuration<WallDuration> {
        ringTime(in: register(of: string))
    }

    // MARK: Private Type Properties

    private static let midLowStringTop = HarpString(.c4)
    private static let midStringTop = HarpString(.c6)

    // MARK: Private Type Methods

    private static func _seconds(_ seconds: UInt) -> PositiveDuration<WallDuration> {
        PositiveDuration(WallDuration(uintValue: seconds * 1_000_000).require()).require()
    }
}

// MARK: - Codable

extension HarpPedalRules: Codable {
}

// MARK: - Hashable

extension HarpPedalRules: Hashable {
}

// MARK: - Sendable

extension HarpPedalRules: Sendable {
}
