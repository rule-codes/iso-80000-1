import ISO_80000_1
import Testing

enum `ISO.80000.1.Prefix Tests` {}

extension `ISO.80000.1.Prefix Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ISO.80000.1.Prefix Tests`.Test.Unit {

    @Test func `the full SI decimal prefix set has 24 members`() {
        #expect(ISO.`80000`.`1`.Prefix.all.count == 24)
        #expect(ISO.`80000`.`1`.Prefix.multiples.count == 12)
        #expect(ISO.`80000`.`1`.Prefix.submultiples.count == 12)
    }

    @Test func `every prefix is decimal`() {
        for prefix in ISO.`80000`.`1`.Prefix.all {
            #expect(prefix.base == 10)
        }
    }

    @Test func `multiples have positive exponents and submultiples negative`() {
        for prefix in ISO.`80000`.`1`.Prefix.multiples {
            #expect(prefix.exponent > 0)
        }
        for prefix in ISO.`80000`.`1`.Prefix.submultiples {
            #expect(prefix.exponent < 0)
        }
    }

    @Test func `canonical exponents match the standard`() {
        #expect(ISO.`80000`.`1`.Prefix.deca.exponent == 1)
        #expect(ISO.`80000`.`1`.Prefix.hecto.exponent == 2)
        #expect(ISO.`80000`.`1`.Prefix.kilo.exponent == 3)
        #expect(ISO.`80000`.`1`.Prefix.mega.exponent == 6)
        #expect(ISO.`80000`.`1`.Prefix.giga.exponent == 9)
        #expect(ISO.`80000`.`1`.Prefix.tera.exponent == 12)
        #expect(ISO.`80000`.`1`.Prefix.peta.exponent == 15)
        #expect(ISO.`80000`.`1`.Prefix.exa.exponent == 18)
        #expect(ISO.`80000`.`1`.Prefix.zetta.exponent == 21)
        #expect(ISO.`80000`.`1`.Prefix.yotta.exponent == 24)
        #expect(ISO.`80000`.`1`.Prefix.ronna.exponent == 27)
        #expect(ISO.`80000`.`1`.Prefix.quetta.exponent == 30)

        #expect(ISO.`80000`.`1`.Prefix.deci.exponent == -1)
        #expect(ISO.`80000`.`1`.Prefix.centi.exponent == -2)
        #expect(ISO.`80000`.`1`.Prefix.milli.exponent == -3)
        #expect(ISO.`80000`.`1`.Prefix.micro.exponent == -6)
        #expect(ISO.`80000`.`1`.Prefix.nano.exponent == -9)
        #expect(ISO.`80000`.`1`.Prefix.pico.exponent == -12)
        #expect(ISO.`80000`.`1`.Prefix.femto.exponent == -15)
        #expect(ISO.`80000`.`1`.Prefix.atto.exponent == -18)
        #expect(ISO.`80000`.`1`.Prefix.zepto.exponent == -21)
        #expect(ISO.`80000`.`1`.Prefix.yocto.exponent == -24)
        #expect(ISO.`80000`.`1`.Prefix.ronto.exponent == -27)
        #expect(ISO.`80000`.`1`.Prefix.quecto.exponent == -30)
    }

    @Test func `canonical symbols match the standard`() {
        #expect(ISO.`80000`.`1`.Prefix.deca.symbol == "da")
        #expect(ISO.`80000`.`1`.Prefix.kilo.symbol == "k")
        #expect(ISO.`80000`.`1`.Prefix.mega.symbol == "M")
        #expect(ISO.`80000`.`1`.Prefix.giga.symbol == "G")
        #expect(ISO.`80000`.`1`.Prefix.ronna.symbol == "R")
        #expect(ISO.`80000`.`1`.Prefix.quetta.symbol == "Q")
        #expect(ISO.`80000`.`1`.Prefix.milli.symbol == "m")
        #expect(ISO.`80000`.`1`.Prefix.micro.symbol == "µ")
        #expect(ISO.`80000`.`1`.Prefix.nano.symbol == "n")
        #expect(ISO.`80000`.`1`.Prefix.ronto.symbol == "r")
        #expect(ISO.`80000`.`1`.Prefix.quecto.symbol == "q")
    }

    @Test func `factor is derived exactly for small exponents`() {
        #expect(ISO.`80000`.`1`.Prefix.deca.factor == 10.0)
        #expect(ISO.`80000`.`1`.Prefix.hecto.factor == 100.0)
        #expect(ISO.`80000`.`1`.Prefix.kilo.factor == 1000.0)
        #expect(ISO.`80000`.`1`.Prefix.mega.factor == 1_000_000.0)
        #expect(ISO.`80000`.`1`.Prefix.deci.factor == 0.1)
        #expect(ISO.`80000`.`1`.Prefix.centi.factor == 0.01)
        #expect(ISO.`80000`.`1`.Prefix.milli.factor == 0.001)
        #expect(ISO.`80000`.`1`.Prefix.micro.factor == 1e-6)
    }

    @Test func `factor of a prefix on another base is a power of that base`() throws {
        let kibi = try #require(ISO.`80000`.`1`.Prefix(name: "kibi", symbol: "Ki", base: 2, exponent: 10))
        let inverse = try #require(ISO.`80000`.`1`.Prefix(name: "inverse kibi", symbol: "1/Ki", base: 2, exponent: -10))
        #expect(kibi.factor == 1024.0)
        #expect(inverse.factor == 1.0 / 1024.0)
    }

    @Test(arguments: [Int.min, Int.min + 1, -1025, -1024, 0, 1023, 1024, 1025, Int.max - 1, Int.max])
    func `factor of any exponent is the power that floating point gives`(exponent: Int) throws {
        for base in [-2, -1, 0, 1, 2, 3] {
            let prefix = try #require(ISO.`80000`.`1`.Prefix(name: "p", symbol: "p", base: base, exponent: exponent))
            var power = 1.0
            if exponent != 0 {
                let size = abs(base) == 1 ? 1.0 : base == 0 ? 0.0 : (exponent.magnitude < 1024 ? (0..<exponent.magnitude).reduce(1.0) { size, _ in size * Double(abs(base)) } : .infinity)
                power = base < 0 && !exponent.isMultiple(of: 2) ? -size : size
            }
            #expect(prefix.factor == (exponent < 0 ? 1 / power : power))
        }
    }

    @Test func `factor of a decimal prefix beyond Double is infinite or zero`() {
        #expect(ISO.`80000`.`1`.Prefix(name: "p", symbol: "p", exponent: Int.max)?.factor == .infinity)
        #expect(ISO.`80000`.`1`.Prefix(name: "p", symbol: "p", exponent: Int.min)?.factor == 0)
    }

    @Test func `a base or an exponent beyond Int gives no prefix`() {
        #expect(ISO.`80000`.`1`.Prefix(name: "p", symbol: "p", base: 10, exponent: UInt64.max) == nil)
        #expect(ISO.`80000`.`1`.Prefix(name: "p", symbol: "p", base: UInt64.max, exponent: 1) == nil)
        #expect(ISO.`80000`.`1`.Prefix(name: "p", symbol: "p", base: 10, exponent: UInt64(Int64.max))?.exponent == Int.max)
    }

    @Test func `factor handles large exponents without overflow`() {

        #expect(ISO.`80000`.`1`.Prefix.quetta.factor.isFinite)
        #expect(ISO.`80000`.`1`.Prefix.quetta.factor > 1e29)
        #expect(ISO.`80000`.`1`.Prefix.quecto.factor > 0)
        #expect(ISO.`80000`.`1`.Prefix.quecto.factor < 1e-29)
    }

    @Test func `factor equals its decimal literal for every prefix`() {
        let literals: [Int: Double] = [
            -30: 1e-30, -27: 1e-27, -24: 1e-24, -21: 1e-21, -18: 1e-18, -15: 1e-15,
            -12: 1e-12, -9: 1e-9, -6: 1e-6, -3: 1e-3, -2: 1e-2, -1: 1e-1,
            1: 1e1, 2: 1e2, 3: 1e3, 6: 1e6, 9: 1e9, 12: 1e12,
            15: 1e15, 18: 1e18, 21: 1e21, 24: 1e24, 27: 1e27, 30: 1e30,
        ]
        #expect(literals.count == 24)
        for prefix in ISO.`80000`.`1`.Prefix.all {
            #expect(prefix.factor == literals[prefix.exponent])
        }
    }

    @Test func `description is the symbol`() {
        #expect(ISO.`80000`.`1`.Prefix.kilo.description == "k")
        #expect("\(ISO.`80000`.`1`.Prefix.micro)" == "µ")
    }

    @Test func `all is ordered by ascending exponent`() {
        let exponents = ISO.`80000`.`1`.Prefix.all.map(\.exponent)
        #expect(exponents == exponents.sorted())
        #expect(exponents.first == -30)
        #expect(exponents.last == 30)
    }

    @Test func `multiples run from deca to quetta and submultiples from deci to quecto`() {
        #expect(ISO.`80000`.`1`.Prefix.multiples.first == .deca)
        #expect(ISO.`80000`.`1`.Prefix.multiples.last == .quetta)
        #expect(ISO.`80000`.`1`.Prefix.multiples.map(\.exponent) == ISO.`80000`.`1`.Prefix.multiples.map(\.exponent).sorted())
        #expect(ISO.`80000`.`1`.Prefix.submultiples.first == .deci)
        #expect(ISO.`80000`.`1`.Prefix.submultiples.last == .quecto)
        #expect(ISO.`80000`.`1`.Prefix.submultiples.map(\.exponent) == ISO.`80000`.`1`.Prefix.submultiples.map(\.exponent).sorted(by: >))
    }

    @Test func `the micro symbol is the micro sign, not the Greek letter mu`() {
        #expect(Array(ISO.`80000`.`1`.Prefix.micro.symbol.utf8) == [0xC2, 0xB5])
    }

    @Test func `no prefix has a power of zero`() {
        #expect(ISO.`80000`.`1`.Prefix.all.allSatisfy { $0.exponent != 0 })
    }

    @Test func `two prefixes are equal only when name, symbol, base and exponent all match`() {
        let kilo = ISO.`80000`.`1`.Prefix.kilo
        #expect(kilo == ISO.`80000`.`1`.Prefix(name: "kilo", symbol: "k", exponent: 3))
        #expect(kilo != ISO.`80000`.`1`.Prefix(name: "kilo-", symbol: "k", exponent: 3))
        #expect(kilo != ISO.`80000`.`1`.Prefix(name: "kilo", symbol: "K", exponent: 3))
        #expect(kilo != ISO.`80000`.`1`.Prefix(name: "kilo", symbol: "k", base: 2, exponent: 3))
        #expect(kilo != ISO.`80000`.`1`.Prefix(name: "kilo", symbol: "k", exponent: 4))
    }
}
