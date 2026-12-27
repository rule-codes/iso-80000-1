#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_80000_1
    import Testing

    extension Allocations {
        @Test
        func `ISO.80000.1.Prefix.init(name:symbol:base:exponent:)`() {
            Self.record("ISO.`80000`.`1`.Prefix.init(name:symbol:base:exponent:)", expected: 0) {
                Benchmark.consume(ISO.`80000`.`1`.Prefix(name: "kibi", symbol: "Ki", base: 2, exponent: 10))
            }
        }
    }
#endif
