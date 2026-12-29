// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// A change to a catalog or library entry that a copy of it hasn’t taken up yet (see
    /// ``InstrumentCatalog/pendingUpdate(for:)`` and ``LibraryEntry/pendingUpdate(for:)``).
    public struct PendingUpdate {

        // MARK: Public Instance Properties

        /// The facts the entry changed since the copy was made (or last updated): the fields in
        /// which the copy’s snapshot differs from the entry’s current profile.
        public let changedFields: Set<Profile.Field>

        /// A Boolean value indicating whether the copy has been edited, in which case updating
        /// it would replace the edits (see ``Instrument/isEdited``).
        public let isEdited: Bool

        /// The entry, as it is now.
        public let source: Source

        // MARK: Internal Initializers

        //
        // `nil` if `instrument` isn't a copy of `source`, or `source` hasn't changed since.
        //
        internal init?(of instrument: Instrument,
                       from source: Source) {
            guard let origin = instrument.origin,
                  source.isSource(of: origin),
                  source.profile != origin.snapshot
            else { return nil }

            self.changedFields = origin.snapshot.differingFields(from: source.profile)
            self.isEdited = instrument.isEdited
            self.source = source
        }
    }
}

// MARK: - Hashable

extension Instrument.PendingUpdate: Hashable {
}

// MARK: - Sendable

extension Instrument.PendingUpdate: Sendable {
}
