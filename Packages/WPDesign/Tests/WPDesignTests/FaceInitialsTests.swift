import Testing
@testable import WPDesign

struct FaceInitialsTests {
    @Test(arguments: [
        ("Pip", "P"),
        ("Pip Marlow", "PM"),
        ("juniper bartholomew quillfeather", "JQ"),
        ("  Pip \n  Marlow  ", "PM"),
        ("(Pip) Marlow -", "PM"),
        ("بدر", "ب"),
        ("بدر النجمي", "ب\u{200C}ا"),
        ("", ""),
        ("   ", "")
    ])
    func initialsComeFromTheFirstAndLastWord(name: String, expected: String) {
        #expect(WPFace.initials(of: name) == expected)
    }
}
