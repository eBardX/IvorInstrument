// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import IvorTuning
import Testing

struct PitchEDO12HeightTests {
}

// MARK: -

extension PitchEDO12HeightTests {
    @Test
    func edo12Height_accidentals() throws {
        #expect(try #require(Pitch(plain: "D𝄫4")).edo12Height == 48)
        #expect(try #require(Pitch(plain: "D♭4")).edo12Height == 49)
        #expect(try #require(Pitch(plain: "D♯4")).edo12Height == 51)
        #expect(try #require(Pitch(plain: "D𝄪4")).edo12Height == 52)
    }

    @Test
    func edo12Height_c0IsZero() throws {
        #expect(try #require(Pitch(plain: "C0")).edo12Height == 0)
    }

    @Test
    func edo12Height_enharmonicsAreEqual() throws {
        let bSharp3 = try #require(Pitch(plain: "B♯3"))
        let c4 = try #require(Pitch(plain: "C4"))
        let cFlat4 = try #require(Pitch(plain: "C♭4"))
        let b3 = try #require(Pitch(plain: "B3"))

        #expect(bSharp3.edo12Height == 48)
        #expect(c4.edo12Height == 48)
        #expect(cFlat4.edo12Height == b3.edo12Height)
    }

    @Test
    func edo12Height_letters() throws {
        let expected: [(String, Int)] = [("C4", 48),
                                         ("D4", 50),
                                         ("E4", 52),
                                         ("F4", 53),
                                         ("G4", 55),
                                         ("A4", 57),
                                         ("B4", 59)]

        for (plain, height) in expected {
            #expect(try #require(Pitch(plain: plain)).edo12Height == height)
        }
    }

    @Test
    func edo12Height_octaves() throws {
        #expect(try #require(Pitch(plain: "A0")).edo12Height == 9)
        #expect(try #require(Pitch(plain: "C8")).edo12Height == 96)
    }
}
