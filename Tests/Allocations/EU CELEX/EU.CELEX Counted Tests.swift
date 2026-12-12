#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import EU_CELEX
    import Testing

    extension Allocations {

        @Test
        func `EU.CELEX init from text`() {
            Self.record("EU.CELEX.init(_:)", expected: 0) {
                do { Benchmark.consume(try EU.CELEX("32016R0679")) } catch {}
            }
        }

        @Test
        func `EU.CELEX description`() throws {
            let act = try EU.CELEX("32016R0679")
            Self.record("EU.CELEX.description", expected: 0) {
                Benchmark.consume(act.description)
            }
        }

        @Test
        func `EU.CELEX.Sector init from code`() {
            Self.record("EU.CELEX.Sector.init(code:)", expected: 0) {
                Benchmark.consume(EU.CELEX.Sector(code: "3"))
            }
        }
    }
#endif
