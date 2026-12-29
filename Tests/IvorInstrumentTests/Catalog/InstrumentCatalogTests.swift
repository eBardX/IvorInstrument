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
    func entries_clefs() {
        let clefs = Dictionary(uniqueKeysWithValues: InstrumentCatalog.entries.map { ($0.catalogID.stringValue, $0.profile.clefs) })

        for (catalogID, entryClefs) in clefs {
            #expect(!entryClefs.isEmpty, "\(catalogID)")
            #expect(Set(entryClefs).count == entryClefs.count, "\(catalogID)")
        }

        #expect(clefs["viola"] == [.alto, .treble])
        #expect(clefs["cello"] == [.bass, .tenor, .treble])
        #expect(clefs["trombone"] == [.bass, .tenor, .alto])
        #expect(clefs["piano"] == [.treble, .bass])
        #expect(clefs["harp"] == [.treble, .bass])
        #expect(clefs["tenor"] == [.treble8vb])
        #expect(clefs["guitar"] == [.treble])
        #expect(clefs["timpani"] == [.bass])
    }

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
        #expect(InstrumentCatalog.entries.count == 42)
    }

    @Test
    func entries_everyEntryHasRanges() {
        for entry in InstrumentCatalog.entries {
            #expect(entry.profile.ranges != nil, "\(entry.catalogID)")
        }
    }

    @Test
    func entries_familyOrder() {
        let families = InstrumentCatalog.entries.compactMap(\.profile.family)
        let order = Instrument.Family.allCases

        #expect(families == families.sorted { order.firstIndex(of: $0)! < order.firstIndex(of: $1)! })  // swiftlint:disable:this force_unwrapping
    }

    @Test
    func entries_fixedPitchHavePossibleRangeOnly() {
        let fixed: Set = ["glockenspiel",
                          "xylophone",
                          "marimba",
                          "vibraphone",
                          "tubular-bells",
                          "piano",
                          "celesta",
                          "organ",
                          "harp"]

        for entry in InstrumentCatalog.entries where fixed.contains(entry.catalogID.stringValue) {
            #expect(entry.profile.ranges?.professional == nil, "\(entry.catalogID)")
            #expect(entry.profile.ranges?.amateur == nil, "\(entry.catalogID)")
        }
    }

    @Test
    func entries_harpIsOnlyPedalHarp() {
        let pedalHarps = InstrumentCatalog.entries.filter(\.profile.isPedalHarp).map(\.catalogID.stringValue)

        #expect(pedalHarps == ["harp"])
    }

    @Test
    func entries_haveNoChangeTime() {
        #expect(InstrumentCatalog.entries.allSatisfy { $0.profile.changeTime == nil })
    }

    @Test
    func entries_maximumPolyphony() {
        let families = Dictionary(grouping: InstrumentCatalog.entries, by: \.profile.family).mapValues { Set($0.map(\.catalogID.stringValue)) }

        #expect(catalogIDs(maximumPolyphony: 1) == [.brass, .voice, .woodwind].reduce(into: []) { $0.formUnion(families[$1] ?? []) })
        #expect(catalogIDs(maximumPolyphony: 2) == families[.bowedString])
        #expect(catalogIDs(maximumPolyphony: 6) == ["guitar"])
        #expect(catalogIDs(maximumPolyphony: 8) == ["harp"])
        #expect(catalogIDs(maximumPolyphony: 10) == ["celesta", "piano"])
        #expect(catalogIDs(maximumPolyphony: nil) == families[.percussion]?.union(["organ"]))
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
    func entries_pedals() {
        let withPedals = InstrumentCatalog.entries
            .filter { !$0.profile.pedals.isEmpty }
            .map { "\($0.catalogID): \(Pedal.allCases.filter($0.profile.pedals.contains).map(\.rawValue))" }

        #expect(withPedals.sorted() == [#"celesta: ["sustain"]"#,
                                        #"piano: ["sustain", "sostenuto", "soft"]"#,
                                        #"tubular-bells: ["sustain"]"#,
                                        #"vibraphone: ["sustain"]"#])
    }

    @Test
    func entries_rangesRoundTrip() throws {
        for entry in InstrumentCatalog.entries {
            let ranges = try #require(entry.profile.ranges, "\(entry.catalogID)")

            #expect(try codingRoundTrip(ranges) == ranges, "\(entry.catalogID)")
        }
    }

    @Test
    func entries_rangesSoundThroughTransposition() {
        for entry in InstrumentCatalog.entries {
            #expect(entry.profile.ranges?.sounding(through: entry.profile.transposition) != nil, "\(entry.catalogID)")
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
    func pendingUpdate_changedEntry() throws {
        let copy = try staleCopy(edited: false)
        let update = try #require(InstrumentCatalog.pendingUpdate(for: copy))

        #expect(update.source == .catalog(.clarinetInBFlat))
        #expect(update.changedFields == [.transposition])
        #expect(!update.isEdited)
    }

    @Test
    func pendingUpdate_editedCopy() throws {
        let copy = try staleCopy(edited: true)

        #expect(InstrumentCatalog.pendingUpdate(for: copy)?.isEdited == true)
    }

    @Test
    func pendingUpdate_missingEntry() throws {
        var copy = try makeInstrument("Kazoo")

        copy.origin = Instrument.Origin(catalogID: "kazoo",
                                        snapshot: Instrument.Profile())

        #expect(InstrumentCatalog.pendingUpdate(for: copy) == nil)
    }

    @Test
    func pendingUpdate_noneForFreshCopiesOrPlainDefinitions() {
        for entry in InstrumentCatalog.entries {
            #expect(InstrumentCatalog.pendingUpdate(for: entry.instrument()) == nil, "\(entry.catalogID)")
        }

        #expect(InstrumentCatalog.pendingUpdate(for: .vanilla) == nil)
    }

    @Test
    func primaries_expected() {
        let ids = InstrumentCatalog.entries.filter(\.isPrimary).map(\.catalogID.stringValue)

        #expect(Set(ids) == ["horn-in-f",
                             "trumpet-in-b-flat",
                             "clarinet-in-b-flat",
                             "double-bass"])
    }

    @Test
    func primaries_oneInEachGroup() {
        let bySound = Dictionary(grouping: InstrumentCatalog.entries) { $0.profile.soundID?.stringValue ?? "" }
        let byBase = Dictionary(grouping: InstrumentCatalog.entries) {
            InstrumentCatalog.NameNormalizer.baseName(of: $0.name).lowercased()
        }

        for (group, entries) in Array(bySound) + Array(byBase) {
            let primaries = entries.filter(\.isPrimary).count

            #expect(primaries <= 1, "\(group)")

            if entries.count > 1 {
                #expect(primaries == 1, "\(group)")
            }
        }
    }

    @Test
    func search_emptyReturnsAll() {
        #expect(InstrumentCatalog.search("") == InstrumentCatalog.entries)
        #expect(InstrumentCatalog.search("  \n") == InstrumentCatalog.entries)
    }

    @Test
    func search_ignoresCaseAndDiacritics() {
        #expect(InstrumentCatalog.search("CELESTA").map(\.catalogID) == ["celesta"])
        #expect(InstrumentCatalog.search("célesta").map(\.catalogID) == ["celesta"])
    }

    @Test
    func search_matchesShortName() {
        let ids = InstrumentCatalog.search("Vc.").map(\.catalogID)

        #expect(ids == ["cello"])
    }

    @Test
    func search_preservesOrder() {
        let ids = InstrumentCatalog.search(" clarinet ").map(\.catalogID.stringValue)

        #expect(ids == ["clarinet-in-b-flat",
                        "clarinet-in-a",
                        "bass-clarinet"])
    }

    @Test(arguments: ["clarinet-in-b-flat",
                      "clarinet-in-a",
                      "horn-in-f",
                      "trumpet-in-b-flat",
                      "trumpet-in-c",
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

    @Test
    func transpositions_matchTable() {
        let table: [String: String] = ["piccolo": "+P8",
                                       "alto-flute": "-P4",
                                       "bass-flute": "-P8",
                                       "english-horn": "-P5",
                                       "clarinet-in-b-flat": "-M2",
                                       "clarinet-in-a": "-m3",
                                       "bass-clarinet": "-M9",
                                       "contrabassoon": "-P8",
                                       "soprano-saxophone": "-M2",
                                       "alto-saxophone": "-M6",
                                       "tenor-saxophone": "-M9",
                                       "baritone-saxophone": "-M13",
                                       "horn-in-f": "-P5",
                                       "trumpet-in-b-flat": "-M2",
                                       "glockenspiel": "+P15",
                                       "xylophone": "+P8",
                                       "celesta": "+P8",
                                       "guitar": "-P8",
                                       "double-bass": "-P8",
                                       "tenor": "-P8"]

        #expect(table.count == 20)

        for entry in InstrumentCatalog.entries {
            #expect(entry.profile.transposition?.stringValue == table[entry.catalogID.stringValue],
                    "\(entry.catalogID)")
        }
    }
}
