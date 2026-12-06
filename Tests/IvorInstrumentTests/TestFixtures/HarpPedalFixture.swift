// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument

//
// Harp pedal settings shared by the harp pedal suites.
//
internal enum HarpPedalFixture {

    // MARK: Internal Type Properties

    internal static let allFlat = HarpPedals(d: .flat,
                                             c: .flat,
                                             b: .flat,
                                             e: .flat,
                                             f: .flat,
                                             g: .flat,
                                             a: .flat)

    internal static let allSharp = HarpPedals(d: .sharp,
                                              c: .sharp,
                                              b: .sharp,
                                              e: .sharp,
                                              f: .sharp,
                                              g: .sharp,
                                              a: .sharp)

    internal static let eFlatMajor = HarpPedals(d: .natural,
                                                c: .natural,
                                                b: .flat,
                                                e: .flat,
                                                f: .natural,
                                                g: .natural,
                                                a: .flat)
}
