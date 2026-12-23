import ISO_80000_1
import Testing

@Suite
struct `ISO.80000-1 Tests` {
    @Test
    func `the old path names the same type as the part under its family`() {
        #expect(ISO.`80000-1`.self == ISO.`80000`.`1`.self)
    }
}
