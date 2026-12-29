// © 2026 John Gary Pusey (see LICENSE.md)

private import Foundation

/// The built-in catalog of instrument definitions.
///
/// The catalog holds common orchestral, band, keyboard, plucked-string, vocal and
/// pitched-percussion instruments, each with a family, a MusicXML standard sound ID and a default
/// General MIDI program. A work never refers to the catalog: it holds copies of the entries it
/// uses (see ``Entry/instrument()``), so a later change to the catalog can’t quietly change a
/// finished piece.
///
/// Every entry has ranges, in written pitch with C4 as middle C. They follow standard
/// orchestration and voice references, which disagree at the edges, especially for amateurs.
/// A grade an entry leaves out falls back to the next wider one, and the fixed-pitch percussion,
/// keyboard and harp entries give only the possible range, since their bars, keys or strings are
/// the limit (see ``Instrument/Grade``).
public enum InstrumentCatalog {
}

// MARK: -

extension InstrumentCatalog {

    // MARK: Public Type Properties

    /// Every catalog entry, by family in score order (see ``Instrument/Family``), and within a
    /// family in score order.
    public static let entries: [Entry] = Instrument.Family.allCases.flatMap { Entry.entries(in: $0) }

    // MARK: Public Type Methods

    /// Returns the catalog entries in a family, in score order.
    ///
    /// - Parameter family: The family.
    ///
    /// - Returns:  The entries whose profile names `family`.
    public static func entries(in family: Instrument.Family) -> [Entry] {
        Entry.entries(in: family)
    }

    /// Returns the catalog entry with the given ID.
    ///
    /// - Parameter catalogID:  The ID of the entry.
    ///
    /// - Returns:  The entry, or `nil` if the catalog has none with `catalogID`.
    public static func entry(_ catalogID: Instrument.CatalogID) -> Entry? {
        entriesByID[catalogID]
    }

    /// Returns a Boolean value indicating whether the catalog entry a copy came from has changed
    /// since the copy was made.
    ///
    /// Only the profile counts, as for ``Instrument/isEdited``: a change to the entry’s name or
    /// short name doesn’t.
    ///
    /// - Parameter origin: The origin of the copy.
    ///
    /// - Returns:  `true` if the entry’s current profile differs from `origin`’s snapshot;
    ///             `false` if it’s the same, if the catalog no longer has the entry, or if the
    ///             copy follows the library instead (see ``Instrument/Origin/libraryID``).
    public static func hasChanged(_ origin: Instrument.Origin) -> Bool {
        guard origin.libraryID == nil
        else { return false }

        return origin.catalogID.flatMap(entry).map { $0.profile != origin.snapshot } ?? false
    }

    /// Returns what updating a copy of a catalog entry would take up from the catalog.
    ///
    /// - Parameter instrument: The instrument definition.
    ///
    /// - Returns:  The pending update, or `nil` if `instrument` isn’t a copy of a catalog entry
    ///             (or is one by way of the library, which it follows instead), the catalog no
    ///             longer has the entry, or the entry hasn’t changed since the copy was made or
    ///             last updated (see ``hasChanged(_:)``).
    public static func pendingUpdate(for instrument: Instrument) -> Instrument.PendingUpdate? {
        instrument.origin?.catalogID.flatMap(entry).flatMap {
            Instrument.PendingUpdate(of: instrument,
                                     from: .catalog($0))
        }
    }

    /// Returns the catalog entries whose name or short name contains the given text, ignoring
    /// case and diacritics, so that `"célesta"` finds “Celesta.”
    ///
    /// - Parameter text:   The text to look for. Leading and trailing whitespace is ignored.
    ///
    /// - Returns:  The matching entries, in the order of ``entries``; every entry if `text` is
    ///             empty or only whitespace.
    public static func search(_ text: String) -> [Entry] {
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !text.isEmpty
        else { return entries }

        return entries.filter { entry in
            _contains(entry.name, text) || entry.shortName.map { _contains($0, text) } ?? false
        }
    }

    // MARK: Private Type Properties

    private static let entriesByID = Dictionary(uniqueKeysWithValues: entries.map { ($0.catalogID, $0) })

    // MARK: Private Type Methods

    private static func _contains(_ string: String,
                                  _ text: String) -> Bool {
        string.range(of: text,
                     options: [.caseInsensitive, .diacriticInsensitive]) != nil
    }
}
