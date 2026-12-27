extension ISO.`80000`.`1` {

    @frozen public struct Prefix {

        public let name: String

        public let symbol: String

        public let base: Int

        public let exponent: Int
    }
}

extension ISO.`80000`.`1`.Prefix {

    public init?<Integer: BinaryInteger>(name: String, symbol: String, base: Integer = 10, exponent: Integer) {
        guard let base = Int(exactly: base), let exponent = Int(exactly: exponent) else { return nil }
        self.init(name: name, symbol: symbol, base: base, exponent: exponent)
    }
}

extension ISO.`80000`.`1`.Prefix: Equatable {}
extension ISO.`80000`.`1`.Prefix: Hashable {}

extension ISO.`80000`.`1`.Prefix: CustomStringConvertible {
    public var description: String { symbol }
}

extension ISO.`80000`.`1`.Prefix {

    public var factor: Double {
        if base == 10, let literal = Double("1e\(exponent)") {
            return literal
        }
        let magnitude = exponent.magnitude
        let steps = min(magnitude, 1024 + magnitude % 2)
        let power = (0..<steps).reduce(1.0) { product, _ in
            product * Double(base)
        }
        return exponent < 0 ? 1 / power : power
    }
}

extension ISO.`80000`.`1`.Prefix {

    public static let deca = Self(name: "deca", symbol: "da", base: 10, exponent: 1)

    public static let hecto = Self(name: "hecto", symbol: "h", base: 10, exponent: 2)

    public static let kilo = Self(name: "kilo", symbol: "k", base: 10, exponent: 3)

    public static let mega = Self(name: "mega", symbol: "M", base: 10, exponent: 6)

    public static let giga = Self(name: "giga", symbol: "G", base: 10, exponent: 9)

    public static let tera = Self(name: "tera", symbol: "T", base: 10, exponent: 12)

    public static let peta = Self(name: "peta", symbol: "P", base: 10, exponent: 15)

    public static let exa = Self(name: "exa", symbol: "E", base: 10, exponent: 18)

    public static let zetta = Self(name: "zetta", symbol: "Z", base: 10, exponent: 21)

    public static let yotta = Self(name: "yotta", symbol: "Y", base: 10, exponent: 24)

    public static let ronna = Self(name: "ronna", symbol: "R", base: 10, exponent: 27)

    public static let quetta = Self(name: "quetta", symbol: "Q", base: 10, exponent: 30)
}

extension ISO.`80000`.`1`.Prefix {

    public static let deci = Self(name: "deci", symbol: "d", base: 10, exponent: -1)

    public static let centi = Self(name: "centi", symbol: "c", base: 10, exponent: -2)

    public static let milli = Self(name: "milli", symbol: "m", base: 10, exponent: -3)

    public static let micro = Self(name: "micro", symbol: "µ", base: 10, exponent: -6)

    public static let nano = Self(name: "nano", symbol: "n", base: 10, exponent: -9)

    public static let pico = Self(name: "pico", symbol: "p", base: 10, exponent: -12)

    public static let femto = Self(name: "femto", symbol: "f", base: 10, exponent: -15)

    public static let atto = Self(name: "atto", symbol: "a", base: 10, exponent: -18)

    public static let zepto = Self(name: "zepto", symbol: "z", base: 10, exponent: -21)

    public static let yocto = Self(name: "yocto", symbol: "y", base: 10, exponent: -24)

    public static let ronto = Self(name: "ronto", symbol: "r", base: 10, exponent: -27)

    public static let quecto = Self(name: "quecto", symbol: "q", base: 10, exponent: -30)
}

extension ISO.`80000`.`1`.Prefix {

    public static let multiples: [Self] = [
        .deca, .hecto, .kilo, .mega, .giga, .tera,
        .peta, .exa, .zetta, .yotta, .ronna, .quetta,
    ]

    public static let submultiples: [Self] = [
        .deci, .centi, .milli, .micro, .nano, .pico,
        .femto, .atto, .zepto, .yocto, .ronto, .quecto,
    ]

    public static let all: [Self] = submultiples.reversed() + multiples
}
