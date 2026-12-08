// © 2026 John Gary Pusey (see LICENSE.md)

internal import IvorTuning

extension Pitch {

    // MARK: Internal Instance Properties

    //
    // The number of semitones from C0 to this pitch in 12-tone equal temperament, so that
    // pitches spelled differently can be compared by height: B♯3 and C4 are both 48.
    //
    internal var edo12Height: Int {
        let letterHeight = switch letter {
        case .a:
            9

        case .b:
            11

        case .c:
            0

        case .d:
            2

        case .e:
            4

        case .f:
            5

        case .g:
            7
        }

        return (12 * octave.intValue) + letterHeight + accidental.order
    }
}
