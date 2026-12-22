// © 2026 John Gary Pusey (see LICENSE.md)

/// A matcher that finds which of the user’s own definitions an imported instrument
/// corresponds to, as ``InstrumentCatalog/match(names:soundID:transposition:isChoral:)`` does
/// for catalog entries.
///
/// Definitions match by name only. A definition’s sound ID is often a general one, or one it
/// was copied with, so matching by it would let a single violin definition stand in for every
/// violin.
///
/// The names are prepared once, when the matcher is created, so use one matcher for a whole
/// import.
public struct InstrumentMatcher {

    // MARK: Public Initializers

    /// Creates a matcher.
    ///
    /// - Parameter instruments:    The definitions to match, in any order.
    public init(instruments: [Instrument]) {
        self.candidates = instruments.map(Candidate.init)
    }

    // MARK: Private Nested Types

    private struct Candidate {

        // MARK: Fileprivate Initializers

        fileprivate init(_ instrument: Instrument) {
            self.instrument = instrument
            self.keys = Set(([instrument.name] + (instrument.shortName.map { [$0] } ?? []))
                .map(InstrumentCatalog.NameNormalizer.normalized))
            self.keyWithoutPitch = InstrumentCatalog.NameNormalizer.keyWithoutPitch(for: instrument.name)
        }

        // MARK: Fileprivate Instance Properties

        fileprivate let instrument: Instrument
        fileprivate let keys: Set<String>
        fileprivate let keyWithoutPitch: String?
    }

    // MARK: Private Instance Properties

    private let candidates: [Candidate]
}

// MARK: -

extension InstrumentMatcher {

    // MARK: Public Instance Methods

    /// Returns the definition an imported instrument corresponds to, if exactly one does.
    ///
    /// Only definitions that agree with `transposition` are considered. A voice is considered
    /// only when the sound ID is a voice’s or the work looks choral, and with a voice’s sound
    /// ID, only voices are.
    ///
    /// The first name in `names` that matches any of these decides. A definition with exactly
    /// that name matches first; then those whose name or short name equals it once both are
    /// normalized as for the catalog; then those whose name does without its key, so
    /// “Clarinet” matches “Clarinet in A” if no definition is called just “Clarinet”.
    ///
    /// - Parameter names:          The names the file gives the instrument, most telling
    ///                             first, such as its instrument name and then its part
    ///                             name.
    /// - Parameter soundID:        The instrument’s sound ID in the file, or `nil` for none.
    ///                             It only says whether the instrument is a voice.
    /// - Parameter transposition:  What the file says about the instrument’s transposition, or
    ///                             `nil` if it says nothing.
    /// - Parameter isChoral:       Whether the work looks choral (see
    ///                             ``InstrumentCatalog/looksChoral(_:)``), which lets voices
    ///                             match.
    ///
    /// - Returns:  The matching definition, or `nil` if none matches or several match equally
    ///             well.
    public func match(names: [String],
                      soundID: Instrument.SoundID?,
                      transposition: InstrumentCatalog.TranspositionHint?,
                      isChoral: Bool = false) -> Instrument? {
        let isVoice = soundID.map(InstrumentCatalog.isVoice) ?? false
        let eligible = candidates.filter { candidate in
            let profile = candidate.instrument.profile

            guard profile.family == .voice ? isVoice || isChoral : !isVoice
            else { return false }

            return transposition.map { InstrumentCatalog.agrees(profile, with: $0) } ?? true
        }

        guard !eligible.isEmpty
        else { return nil }

        for name in names {
            let matches = Self._matches(for: name,
                                        among: eligible)

            if !matches.isEmpty {
                return matches.count == 1 ? matches[0].instrument : nil
            }
        }

        return nil
    }

    // MARK: Private Type Methods

    //
    // The best matches for one name. An exact match goes first because normalizing drops part
    // numbers, which would make "Synth 1" and "Synth 2" match equally well.
    //
    private static func _matches(for name: String,
                                 among candidates: [Candidate]) -> [Candidate] {
        let exact = candidates.filter { $0.instrument.name == name }

        guard exact.isEmpty
        else { return exact }

        for key in InstrumentCatalog.NameNormalizer.keys(for: name) {
            let byName = candidates.filter { $0.keys.contains(key) }

            guard byName.isEmpty
            else { return byName }

            let withoutPitch = candidates.filter { $0.keyWithoutPitch == key }

            guard withoutPitch.isEmpty
            else { return withoutPitch }
        }

        return []
    }
}

// MARK: - Sendable

extension InstrumentMatcher: Sendable {
}
