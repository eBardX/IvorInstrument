// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing

struct InstrumentCatalogPendingUpdateTests {
}

// MARK: -

extension InstrumentCatalogPendingUpdateTests {
    @Test
    func equality() throws {
        let update1 = try #require(InstrumentCatalog.pendingUpdate(for: staleCopy(edited: false)))
        let update2 = try #require(InstrumentCatalog.pendingUpdate(for: staleCopy(edited: false)))
        let editedUpdate = try #require(InstrumentCatalog.pendingUpdate(for: staleCopy(edited: true)))

        #expect(update1 == update2)
        #expect(update1 != editedUpdate)
    }

    @Test
    func hashable() throws {
        let updates: Set<InstrumentCatalog.PendingUpdate> = try [#require(InstrumentCatalog.pendingUpdate(for: staleCopy(edited: false))),
                                                                 #require(InstrumentCatalog.pendingUpdate(for: staleCopy(edited: false))),
                                                                 #require(InstrumentCatalog.pendingUpdate(for: staleCopy(edited: true)))]

        #expect(updates.count == 2)
    }

    @Test
    func properties_editedCopy() throws {
        let update = try #require(InstrumentCatalog.pendingUpdate(for: staleCopy(edited: true)))

        #expect(update.entry == .clarinetInBFlat)
        #expect(update.changedFields == [.transposition])
        #expect(update.isEdited)
    }

    @Test
    func properties_uneditedCopy() throws {
        let update = try #require(InstrumentCatalog.pendingUpdate(for: staleCopy(edited: false)))

        #expect(update.entry == .clarinetInBFlat)
        #expect(update.changedFields == [.transposition])
        #expect(!update.isEdited)
    }
}
