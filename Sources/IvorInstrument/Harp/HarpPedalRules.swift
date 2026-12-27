// © 2026 John Gary Pusey (see LICENSE.md)

public import IvorTiming
public import IvorTuning

private import XestiTools

/// The thresholds the harp pedal checks use: how long pedal changes take, and how long the strings
/// ring, the bass wire strings longest.
///
/// The default times come from Kondonassis, *The Composer’s Guide to Writing Well for the Modern
/// Harp*, which gives its timing rules in beats at ♩ = 60, and so in seconds. The exception is
/// ``gutRingTime``: the book gives no time for gut and nylon strings, so its default is an
/// estimate. The default ``wireStringTop`` comes from harp string charts. Players and harps
/// differ, so each threshold can be changed, and a pedal harp’s definition can carry its own (see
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
    /// - Parameter gutRingTime:    How long a gut or nylon string (any above `wireStringTop`)
    ///                             rings after it’s played, during which its letter’s pedal
    ///                             shouldn’t move. Defaults to 4 seconds.
    /// - Parameter wireRingTime:   How long a bass wire string rings after it’s played, during
    ///                             which its letter’s pedal shouldn’t move. Defaults to 11
    ///                             seconds.
    /// - Parameter wireStringTop:  The highest bass wire string. Defaults to G2.
    public init(changeTime: PositiveDuration<WallDuration> = Self.defaultChangeTime,
                samePedalTime: PositiveDuration<WallDuration> = Self.defaultSamePedalTime,
                gutRingTime: PositiveDuration<WallDuration> = Self.defaultGutRingTime,
                wireRingTime: PositiveDuration<WallDuration> = Self.defaultWireRingTime,
                wireStringTop: Pitch = Self.defaultWireStringTop) {
        self.changeTime = changeTime
        self.gutRingTime = gutRingTime
        self.samePedalTime = samePedalTime
        self.wireRingTime = wireRingTime
        self.wireStringTop = wireStringTop
    }

    // MARK: Public Instance Properties

    /// The least time between two changes by one foot. A change sooner than this after the same
    /// foot’s previous change is a warning.
    public var changeTime: PositiveDuration<WallDuration>

    /// How long a gut or nylon string — any string above ``wireStringTop`` — rings after it’s
    /// played. Moving its letter’s pedal sooner than this after its last attack is a warning,
    /// unless the string is replayed at the change. Shorter than ``wireRingTime``: these strings
    /// die away sooner, and a pedal moved under one bends its pitch rather than buzzing.
    public var gutRingTime: PositiveDuration<WallDuration>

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

    /// The default time a gut or nylon string rings: 4 seconds, an estimate.
    public static let defaultGutRingTime = Self._seconds(4)

    /// The default least time between two changes by one foot that each move only the same
    /// pedal: 1 second.
    public static let defaultSamePedalTime = Self._seconds(1)

    /// The default time a bass wire string rings: 11 seconds, the 3 between any two changes and the
    /// 8 more that the book asks for. The string can sound for longer.
    public static let defaultWireRingTime = Self._seconds(11)

    /// The default highest bass wire string: G2, as harps are commonly strung.
    public static let defaultWireStringTop = Pitch.g2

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
