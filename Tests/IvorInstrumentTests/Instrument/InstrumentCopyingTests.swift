// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCopyingTests {
}

// MARK: -

extension InstrumentCopyingTests {
    @Test
    func initCopying_defaultsToEntryLabels() {
        let entry = InstrumentCatalog.Entry.hornInF
        let copy = Instrument(copying: entry, name: nil, shortName: "ignored")

        #expect(copy == entry.instrument())
    }

    @Test
    func initCopying_emptyNameUsesEntryLabels() {
        let entry = InstrumentCatalog.Entry.hornInF

        #expect(Instrument(copying: entry, name: "  ", shortName: nil) == entry.instrument())
    }

    @Test
    func initCopying_fileLabels() {
        let entry = InstrumentCatalog.Entry.hornInF
        let copy = Instrument(copying: entry, name: "Horn 1", shortName: nil)

        #expect(copy.name == "Horn 1")
        #expect(copy.shortName == nil)
        #expect(copy.profile == entry.profile)
        #expect(copy.origin?.catalogID == entry.catalogID)
        #expect(!copy.isEdited)
    }

    @Test
    func refreshSnapshot_keepsProfile() throws {
        var copy = try staleCopy(edited: true)
        let profile = copy.profile

        let changed = copy.refreshSnapshot(from: .clarinetInBFlat)

        #expect(changed)
        #expect(copy.profile == profile)
        #expect(copy.origin?.snapshot == InstrumentCatalog.Entry.clarinetInBFlat.profile)
        #expect(copy.isEdited)
        #expect(InstrumentCatalog.pendingUpdate(for: copy) == nil)
    }

    @Test
    func refreshSnapshot_wrongEntryChangesNothing() throws {
        var copy = try staleCopy(edited: false)
        let before = copy

        let changed = copy.refreshSnapshot(from: .hornInF)

        #expect(!changed)
        #expect(copy == before)
    }

    @Test
    func replaceProfile_takesEntryProfile() throws {
        var copy = try staleCopy(edited: true)

        copy.rename(to: "Clarinet 1")

        let changed = copy.replaceProfile(from: .clarinetInBFlat)

        #expect(changed)
        #expect(copy.profile == InstrumentCatalog.Entry.clarinetInBFlat.profile)
        #expect(copy.name == "Clarinet 1")
        #expect(!copy.isEdited)
        #expect(InstrumentCatalog.pendingUpdate(for: copy) == nil)
    }

    @Test
    func replaceProfile_wrongEntryChangesNothing() throws {
        var copy = try makeInstrument("Plain")
        let before = copy

        let changed = copy.replaceProfile(from: .hornInF)

        #expect(!changed)
        #expect(copy == before)
    }
}
