// © 2026 John Gary Pusey (see LICENSE.md)

private import Foundation

extension InstrumentCatalog {

    // MARK: Internal Nested Types

    //
    // Reduces an instrument name to the form names are matched in, so that the many ways files
    // write the same instrument compare equal: "Clarinet in Bb 1", "clarinet in B-flat" and
    // "Clarinet B♭" all become "clarinet b♭". Case and diacritics are ignored, periods and
    // hyphens become spaces, "Bb", "B-flat", "B flat" and "B♭" all become "b♭" (likewise for
    // the other flats and sharps), the word "in" is dropped, and so is a trailing part number
    // ("1", "2.", "I", "II").
    //
    internal enum NameNormalizer {
    }
}

// MARK: -

extension InstrumentCatalog.NameNormalizer {

    // MARK: Internal Type Methods

    //
    // A name with its key removed: everything before a final " in …", or the whole name if it
    // has no key ("Horn" for "Horn in F").
    //
    internal static func baseName(of name: String) -> String {
        guard let range = name.range(of: " in ",
                                     options: [.backwards, .caseInsensitive])
        else { return name }

        return String(name[..<range.lowerBound])
    }

    //
    // The keys to look a name up by, in order: the name normalized, then with its plurals made
    // singular ("Clarinets in Bb" as "clarinet b♭"), and the same again without anything in
    // parentheses ("Tpt. (V2k)" as "tpt"), with no key twice and none empty.
    //
    internal static func keys(for name: String) -> [String] {
        var keys: [String] = []

        for variant in [name, _removingParentheses(name)] {
            let key = normalized(variant)

            for candidate in [key, _singular(key)] where !candidate.isEmpty && !keys.contains(candidate) {
                keys.append(candidate)
            }
        }

        return keys
    }

    //
    // A name's key without its final key ("clarinet" for "Clarinet in B♭"), or `nil` if it
    // doesn't end in one: what follows " in " must be a note, so "Violin in scordatura" gives
    // `nil`.
    //
    internal static func keyWithoutPitch(for name: String) -> String? {
        let base = baseName(of: name)
        let pitch = Array(normalized(String(name.dropFirst(base.count + " in ".count))))

        guard let letter = pitch.first,
              letters.contains(letter),
              pitch.dropFirst().isEmpty || pitch.dropFirst() == ["♭"] || pitch.dropFirst() == ["♯"]
        else { return nil }

        return normalized(base)
    }

    internal static func normalized(_ name: String) -> String {
        let folded = name
            .folding(options: [.caseInsensitive, .diacriticInsensitive],
                     locale: nil)
            .replacingOccurrences(of: "-", with: " ")
            .replacingOccurrences(of: ".", with: " ")

        var tokens = _mergingAccidentals(folded.split(whereSeparator: \.isWhitespace).map(String.init))

        tokens.removeAll { $0 == "in" }

        if tokens.count > 1,
           let last = tokens.last,
           _isPartNumber(last) {
            tokens.removeLast()
        }

        return tokens.joined(separator: " ")
    }

    // MARK: Private Type Properties

    private static let flatWords: Set<String> = ["b", "♭", "flat"]

    private static let letters: Set<Character> = ["a", "b", "c", "d", "e", "f", "g"]

    private static let romanDigits: Set<Character> = ["i", "v", "x"]

    private static let sharpWords: Set<String> = ["#", "♯", "sharp"]

    // MARK: Private Type Methods

    private static func _accidentalSign(_ word: String) -> String? {
        if flatWords.contains(word) {
            return "♭"
        }

        if sharpWords.contains(word) {
            return "♯"
        }

        return nil
    }

    //
    // A token that's a letter followed by an accidental ("bb", "f#", "bflat"), as the letter
    // with "♭" or "♯", or `nil` if it isn't one.
    //
    private static func _accidentalToken(_ token: String) -> String? {
        guard let letter = token.first,
              letters.contains(letter)
        else { return nil }

        return _accidentalSign(String(token.dropFirst())).map { String(letter) + $0 }
    }

    private static func _isPartNumber(_ token: String) -> Bool {
        token.allSatisfy { $0.isASCII && $0.isNumber } || (token.count <= 4 && token.allSatisfy(romanDigits.contains))
    }

    //
    // Tokens with each spelled-out key joined into one: "b" "flat" as "b♭", "bb" as "b♭".
    //
    private static func _mergingAccidentals(_ tokens: [String]) -> [String] {
        var result: [String] = []
        var index = tokens.startIndex

        while index < tokens.endIndex {
            let token = tokens[index]
            let next = tokens.index(after: index)

            if token.count == 1,
               let letter = token.first,
               letters.contains(letter),
               next < tokens.endIndex,
               let sign = _accidentalSign(tokens[next]),
               tokens[next] != "b" {
                result.append(token + sign)
                index = tokens.index(after: next)
            } else {
                result.append(_accidentalToken(token) ?? token)
                index = next
            }
        }

        return result
    }

    //
    // A name without anything in parentheses: "Tpt. (V2k)" as "Tpt. ".
    //
    private static func _removingParentheses(_ name: String) -> String {
        name.replacingOccurrences(of: #"\([^)]*\)"#,
                                  with: " ",
                                  options: .regularExpression)
    }

    //
    // A normalized name with each plural word made singular: "basses" as "bass", "oboes" as
    // "oboe", "trumpets" as "trumpet". A word ending in "ss" is left alone, and so is a
    // short one.
    //
    private static func _singular(_ key: String) -> String {
        key.split(separator: " ")
            .map { word in
                if word.hasSuffix("sses") {
                    return String(word.dropLast(2))
                }

                if word.count > 3, word.hasSuffix("s"), !word.hasSuffix("ss") {
                    return String(word.dropLast())
                }

                return String(word)
            }
            .joined(separator: " ")
    }
}
