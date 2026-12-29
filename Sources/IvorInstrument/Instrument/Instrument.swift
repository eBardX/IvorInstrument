// © 2026 John Gary Pusey (see LICENSE.md)

private import XestiTools

/// The definition of an instrument a part plays: what it’s called, and the facts about it that
/// its ``profile`` holds.
///
/// A definition is a plain value. A work holds its own copies, so changing one never affects
/// another work. A copy made from ``InstrumentCatalog``, or from the user’s own library, records
/// where it came from in its ``origin``, so that later changes to the copy, or to what it was
/// copied from, can be detected.
///
/// The name and short name are labels: they never count as an edit (see ``isEdited``).
public struct Instrument {

    // MARK: Public Initializers

    /// Creates an instrument definition, returning `nil` if the name is empty.
    ///
    /// - Parameter name:       The display name. Its whitespace is normalized to a single line,
    ///                         and it must not be empty afterward.
    /// - Parameter shortName:  The short name shown on score systems after the first, such as
    ///                         `"Cl."`, or `nil` for none. Its whitespace is normalized to a
    ///                         single line, and an empty short name is stored as `nil`. Defaults
    ///                         to `nil`.
    /// - Parameter profile:    The facts about the instrument. Defaults to an empty profile.
    public init?(name: String,
                 shortName: String? = nil,
                 profile: Profile = Profile()) {
        self.init(name: name,
                  shortName: shortName,
                  profile: profile,
                  origin: nil)
    }

    // MARK: Public Instance Properties

    /// The display name, with whitespace normalized to a single line; never empty.
    ///
    /// To change it, use ``rename(to:)``.
    public private(set) var name: String

    /// Where this definition was copied from, or `nil` if it wasn’t copied from the catalog or a
    /// library.
    public internal(set) var origin: Origin?

    /// The facts about the instrument.
    public var profile: Profile

    /// The short name shown on score systems after the first, with whitespace normalized to a
    /// single line, or `nil` for none; never empty.
    ///
    /// To change it, use ``setShortName(_:)``.
    public private(set) var shortName: String?

    // MARK: Internal Initializers

    internal init?(name: String,
                   shortName: String?,
                   profile: Profile,
                   origin: Origin?) {
        guard let name = Self._normalized(name)
        else { return nil }

        self.name = name
        self.origin = origin
        self.profile = profile
        self.shortName = shortName.flatMap(Self._normalized)
    }
}

// MARK: -

extension Instrument {

    // MARK: Public Type Properties

    /// An unconstrained instrument named “Vanilla,” with an empty profile and no origin: what a
    /// new work plays unless told otherwise.
    public static let vanilla = Self(name: "Vanilla")!   // swiftlint:disable:this force_unwrapping

    // MARK: Public Instance Properties

    /// A Boolean value indicating whether this definition’s profile differs from the catalog
    /// or library entry it was copied from, as that entry was when copied.
    ///
    /// Always `false` for a definition with no ``origin``. Renaming a copy, or changing its
    /// short name, doesn’t make it edited.
    public var isEdited: Bool {
        origin.map { $0.snapshot != profile } ?? false
    }

    // MARK: Public Instance Methods

    /// Renames this definition, unless the new name is empty.
    ///
    /// - Parameter name:   The new display name. Its whitespace is normalized to a single line.
    ///
    /// - Returns:  `true` if the definition was renamed; `false` if `name` is empty after
    ///             normalization, in which case the name is unchanged.
    @discardableResult
    public mutating func rename(to name: String) -> Bool {
        guard let name = Self._normalized(name)
        else { return false }

        self.name = name

        return true
    }

    /// Sets this definition’s short name.
    ///
    /// - Parameter shortName:  The new short name, or `nil` for none. Its whitespace is
    ///                         normalized to a single line, and an empty short name is stored as
    ///                         `nil`.
    public mutating func setShortName(_ shortName: String?) {
        self.shortName = shortName.flatMap(Self._normalized)
    }

    // MARK: Private Type Methods

    private static func _normalized(_ text: String) -> String? {
        let normalized = text.normalizingWhitespace()

        return normalized.isEmpty ? nil : normalized
    }
}

// MARK: - Codable

extension Instrument: Codable {

    // MARK: Public Initializers

    /// Creates an instrument definition by decoding from the provided decoder.
    ///
    /// - Parameter decoder:    The decoder to read from.
    ///
    /// - Throws:   `DecodingError` if the encoded data is invalid or corrupted, or if the name is
    ///             empty.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        let name = try container.decode(String.self,
                                        forKey: .name)

        let shortName = try container.decodeIfPresent(String.self,
                                                      forKey: .shortName)

        let profile = try container.decode(Profile.self,
                                           forKey: .profile)

        let origin = try container.decodeIfPresent(Origin.self,
                                                   forKey: .origin)

        guard let instrument = Self(name: name,
                                    shortName: shortName,
                                    profile: profile,
                                    origin: origin)
        else { throw DecodingError.dataCorruptedError(forKey: .name,
                                                      in: container,
                                                      debugDescription: "Empty instrument name") }

        self = instrument
    }

    // MARK: Public Instance Methods

    /// Encodes this instrument definition into the provided encoder.
    ///
    /// - Parameter encoder:    The encoder to write to.
    ///
    /// - Throws:   `EncodingError` if the value cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        //
        // Maintain order:
        //
        try container.encode(name,
                             forKey: .name)

        try container.encodeIfPresent(shortName,
                                      forKey: .shortName)

        try container.encode(profile,
                             forKey: .profile)

        try container.encodeIfPresent(origin,
                                      forKey: .origin)
    }

    // MARK: Private Nested Types

    private enum CodingKeys: String, CodingKey {
        case name
        case origin
        case profile
        case shortName
    }
}

// MARK: - Hashable

extension Instrument: Hashable {
}

// MARK: - Sendable

extension Instrument: Sendable {
}
