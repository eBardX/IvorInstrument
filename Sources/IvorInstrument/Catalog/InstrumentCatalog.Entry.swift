// © 2026 John Gary Pusey (see LICENSE.md)

internal import XestiTools

extension InstrumentCatalog {

    // MARK: Public Nested Types

    /// An instrument definition in the built-in catalog.
    ///
    /// Each entry is available as a type property, such as ``clarinetInBFlat``, whose name is
    /// its ``catalogID`` in camel case. An entry is copied into a work with ``instrument()``.
    public struct Entry {

        // MARK: Public Instance Properties

        /// Other names and abbreviations scores and files commonly give the instrument, such as
        /// “Clar.” or “French Horn”, which ``InstrumentCatalog/match(names:soundID:transposition:isChoral:)``
        /// accepts as well as ``name`` and ``shortName``.
        public let alternativeNames: [String]

        /// The ID of this entry, which never changes once the entry ships.
        public let catalogID: Instrument.CatalogID

        /// A Boolean value indicating whether this entry is the one to choose when an imported
        /// instrument matches several entries equally well: entries sharing a sound ID, or
        /// sharing a name but for their key, such as the clarinets in B♭ and in A (see
        /// ``InstrumentCatalog/match(names:soundID:transposition:isChoral:)``).
        public let isPrimary: Bool

        /// The display name.
        public let name: String

        /// The facts about the instrument.
        public let profile: Instrument.Profile

        /// The short name shown on score systems after the first.
        public let shortName: String?

        // MARK: Internal Initializers

        //
        // Catalog data is written in code, so an invalid value is a programmer error, which the
        // catalog's tests catch; it traps rather than failing quietly. Unlike a profile's, an
        // entry's pedals default to none: most instruments have none, so only those that do say
        // so. Without a polyphony of its own, an entry has its family's.
        //
        internal init(catalogID: String,
                      name: String,
                      shortName: String,
                      alternativeNames: [String] = [],
                      family: Instrument.Family,
                      soundID: String,
                      program: Int,
                      transposition: String? = nil,
                      ranges: String? = nil,
                      clefs: [Instrument.Clef],
                      pedals: Set<Pedal> = [],
                      isPedalHarp: Bool = false,
                      maximumPolyphony: Instrument.Polyphony? = nil,
                      isPrimary: Bool = false) {
            // swiftlint:disable force_try force_unwrapping
            self.alternativeNames = alternativeNames
            self.catalogID = Instrument.CatalogID(stringValue: catalogID)!
            self.isPrimary = isPrimary
            self.name = name
            self.profile = Instrument.Profile(family: family,
                                              soundID: Instrument.SoundID(stringValue: soundID)!,
                                              defaultProgram: Instrument.DefaultProgram(program: program)!,
                                              transposition: transposition.map { try! Instrument.Transposition(stringValue: $0) },
                                              ranges: ranges.map { try! Self._parseRanges($0) },
                                              clefs: clefs,
                                              pedals: pedals,
                                              isPedalHarp: isPedalHarp,
                                              maximumPolyphony: maximumPolyphony ?? Self._maximumPolyphony(of: family))
            self.shortName = shortName
            // swiftlint:enable force_try force_unwrapping
        }
    }
}

// MARK: -

extension InstrumentCatalog.Entry {

    // MARK: Public Instance Methods

    /// Returns a copy of this entry as an instrument definition, recording this entry and its
    /// current profile as the copy’s origin.
    ///
    /// - Returns:  The copy, which isn’t edited (see ``Instrument/isEdited``).
    public func instrument() -> Instrument {
        // swiftlint:disable force_unwrapping
        Instrument(name: name,
                   shortName: shortName,
                   profile: profile,
                   origin: Instrument.Origin(catalogID: catalogID,
                                             snapshot: profile))!
        // swiftlint:enable force_unwrapping
    }

    // MARK: Internal Type Methods

    internal static func entries(in family: Instrument.Family) -> [Self] {
        switch family {
        case .bowedString:
            bowedStrings

        case .brass:
            brass

        case .keyboard:
            keyboards

        case .percussion:
            percussion

        case .pluckedString:
            pluckedStrings

        case .voice:
            voices

        case .woodwind:
            woodwinds
        }
    }

    // MARK: Private Type Methods

    //
    // The most notes a player can sound at once on any instrument of a family; `nil` where there's
    // no limit, or the instruments differ.
    //
    private static func _maximumPolyphony(of family: Instrument.Family) -> Instrument.Polyphony? {
        switch family {
        case .bowedString:
            2

        case .brass,
             .voice,
             .woodwind:
            1

        case .keyboard,
             .percussion,
             .pluckedString:
            nil
        }
    }

    //
    // Ranges in the catalog's compact form: the possible, professional and amateur spans,
    // with `|` between grades and `,` between spans, such as "E3...C7 | E3...A6 | E3...C6".
    // A grade left out (fewer `|`) falls back to the next wider one.
    //
    private static func _parseRanges(_ text: String) throws(Instrument.Ranges.ValidationError) -> Instrument.Ranges {
        var grades: [[Instrument.Ranges.Span]] = []

        for gradeText in text.split(separator: "|") {
            var spans: [Instrument.Ranges.Span] = []

            for spanText in gradeText.split(separator: ",") {
                try spans.append(Instrument.Ranges.Span(stringValue: String(spanText.filter { $0 != " " })))
            }

            grades.append(spans)
        }

        return try Instrument.Ranges(possible: grades.first ?? [],
                                     professional: grades.count > 1 ? grades[1] : nil,
                                     amateur: grades.count > 2 ? grades[2] : nil)
    }
}

// MARK: - Hashable

extension InstrumentCatalog.Entry: Hashable {
}

// MARK: - Identifiable

extension InstrumentCatalog.Entry: Identifiable {

    // MARK: Public Instance Properties

    /// The identity of this entry: its ``catalogID``.
    public var id: Instrument.CatalogID {
        catalogID
    }
}

// MARK: - Sendable

extension InstrumentCatalog.Entry: Sendable {
}
