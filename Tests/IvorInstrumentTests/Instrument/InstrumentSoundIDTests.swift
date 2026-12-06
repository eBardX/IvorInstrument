// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentSoundIDTests {
}

// MARK: -

extension InstrumentSoundIDTests {
    @Test
    func codingRoundTrip() throws {
        let soundID: Instrument.SoundID = "wind.reed.clarinet.bflat"

        #expect(try IvorInstrumentTests.codingRoundTrip(soundID) == soundID)
        #expect(try encodedJSON(soundID) == #""wind.reed.clarinet.bflat""#)
    }

    @Test(arguments: ["drum.timpani",
                      "brass.french-horn",
                      "wind.reed.clarinet.bflat",
                      "metal.bells.jingle-bell",
                      "synth.tone.sawtooth",
                      "voice"])
    func isValid_accepts(stringValue: String) {
        #expect(Instrument.SoundID.isValid(stringValue))
        #expect(Instrument.SoundID(stringValue: stringValue)?.stringValue == stringValue)
    }

    @Test(arguments: ["",
                      "Wind.flutes",
                      "wind..flutes",
                      ".wind",
                      "wind.",
                      "brass.french--horn",
                      "brass.-horn",
                      "brass.horn-",
                      "brass french-horn",
                      "brass_horn"])
    func isValid_rejects(stringValue: String) {
        #expect(!Instrument.SoundID.isValid(stringValue))
        #expect(Instrument.SoundID(stringValue: stringValue) == nil)
    }
}
