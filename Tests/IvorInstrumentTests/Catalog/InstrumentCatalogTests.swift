// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogTests {
}

// MARK: -

extension InstrumentCatalogTests {
    @Test
    func entries_completeProfiles() {
        for entry in InstrumentCatalog.entries {
            #expect(entry.profile.family != nil, "\(entry.catalogID)")
            #expect(entry.profile.soundID != nil, "\(entry.catalogID)")
            #expect(entry.profile.defaultProgram != nil, "\(entry.catalogID)")
            #expect(entry.profile.defaultProgram?.bank == nil, "\(entry.catalogID)")
        }
    }

    @Test
    func entries_count() {
        #expect(InstrumentCatalog.entries.count == 104)
    }

    @Test
    func entries_familyOrder() {
        let families = InstrumentCatalog.entries.compactMap(\.profile.family)
        let order = Instrument.Family.allCases

        #expect(families == families.sorted { order.firstIndex(of: $0)! < order.firstIndex(of: $1)! })  // swiftlint:disable:this force_unwrapping
    }

    @Test
    func entries_namesAreNormalized() {
        for entry in InstrumentCatalog.entries {
            #expect(entry.name == entry.name.trimmingCharacters(in: .whitespacesAndNewlines), "\(entry.catalogID)")
            #expect(!entry.name.isEmpty, "\(entry.catalogID)")
            #expect(entry.shortName.map { !$0.isEmpty } ?? true, "\(entry.catalogID)")
        }
    }

    @Test
    func entries_uniqueIDs() {
        let ids = InstrumentCatalog.entries.map(\.catalogID)

        #expect(Set(ids).count == ids.count)
    }

    @Test
    func entries_uniqueNames() {
        let names = InstrumentCatalog.entries.map(\.name)

        #expect(Set(names).count == names.count)
    }

    @Test
    func entriesIn_partitionEntries() {
        var all: [InstrumentCatalog.Entry] = []

        for family in Instrument.Family.allCases {
            let entries = InstrumentCatalog.entries(in: family)

            #expect(!entries.isEmpty, "\(family)")
            #expect(entries.allSatisfy { $0.profile.family == family }, "\(family)")

            all += entries
        }

        #expect(all == InstrumentCatalog.entries)
    }

    @Test
    func entry_findsEach() {
        for entry in InstrumentCatalog.entries {
            #expect(InstrumentCatalog.entry(entry.catalogID) == entry)
        }
    }

    @Test
    func entry_unknownIsNil() {
        #expect(InstrumentCatalog.entry("kazoo") == nil)
    }

    @Test
    func hasChanged_differentSnapshot() throws {
        let origin = try Instrument.Origin(catalogID: "flute",
                                           snapshot: Instrument.Profile(family: .woodwind,
                                                                        soundID: "wind.flutes.flute",
                                                                        defaultProgram: makeProgram(73)))

        #expect(InstrumentCatalog.hasChanged(origin))
    }

    @Test
    func hasChanged_freshCopy() throws {
        for entry in InstrumentCatalog.entries {
            let origin = try #require(entry.instrument().origin)

            #expect(!InstrumentCatalog.hasChanged(origin))
        }
    }

    @Test
    func hasChanged_missingEntry() {
        let origin = Instrument.Origin(catalogID: "kazoo",
                                       snapshot: Instrument.Profile())

        #expect(!InstrumentCatalog.hasChanged(origin))
    }

    @Test
    func search_emptyReturnsAll() {
        #expect(InstrumentCatalog.search("") == InstrumentCatalog.entries)
        #expect(InstrumentCatalog.search("  \n") == InstrumentCatalog.entries)
    }

    @Test
    func search_ignoresCaseAndDiacritics() {
        #expect(InstrumentCatalog.search("FLUGEL").map(\.catalogID) == ["flugelhorn"])
        #expect(InstrumentCatalog.search("bandoneon").map(\.catalogID) == ["bandoneon"])
    }

    @Test
    func search_matchesShortName() {
        let ids = InstrumentCatalog.search("Vc.").map(\.catalogID)

        #expect(ids == ["cello"])
    }

    @Test
    func search_preservesOrder() {
        let ids = InstrumentCatalog.search(" clarinet ").map(\.catalogID.stringValue)

        #expect(ids == ["clarinet-in-e-flat",
                        "clarinet-in-b-flat",
                        "clarinet-in-a",
                        "alto-clarinet",
                        "bass-clarinet",
                        "contrabass-clarinet"])
    }

    @Test(arguments: ["clarinet-in-b-flat",
                      "clarinet-in-a",
                      "clarinet-in-e-flat",
                      "horn-in-f",
                      "horn-in-e-flat",
                      "trumpet-in-b-flat",
                      "trumpet-in-c",
                      "trumpet-in-d",
                      "piccolo",
                      "double-bass",
                      "guitar",
                      "contrabassoon",
                      "soprano-saxophone",
                      "alto-saxophone",
                      "tenor-saxophone",
                      "baritone-saxophone"])
    func transposingVariantsPresent(catalogID: String) {
        #expect(InstrumentCatalog.entry(Instrument.CatalogID(catalogID)) != nil)
    }
}
