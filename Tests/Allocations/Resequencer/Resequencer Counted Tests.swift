#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Ordinal
    import Resequencer
    import Testing

    extension Allocations {
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let window = Cardinal(Swift.UInt(8))
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let first = Ordinal(Swift.UInt(0))

        @Test
        func `Resequencer.init(from:window:) by hand`() {
            Self.record("Resequencer.init(from:window:)", expected: 1) {
                Benchmark.consume(Resequencer<Swift.Int>(from: Self.first, window: Self.window).count)
            }
        }

        @Test
        func `Resequencer.arrive(_:at:) by hand`() {
            var resequencer = Resequencer<Swift.Int>(from: Self.first, window: Self.window)
            Self.record("Resequencer.arrive(_:at:)", expected: 3) {
                if let position = resequencer.next {
                    do throws(Resequencer<Swift.Int>.Error) {
                        try resequencer.arrive(7, at: position)
                    } catch {}
                }
                Benchmark.consume(resequencer.release())
            }
        }

        @Test
        func `Resequencer.release() by hand`() {
            var resequencer = Resequencer<Swift.Int>(from: Self.first, window: Self.window)
            Self.record("Resequencer.release()", expected: 3) {
                if let position = resequencer.next {
                    do throws(Resequencer<Swift.Int>.Error) {
                        try resequencer.arrive(7, at: position)
                    } catch {}
                }
                Benchmark.consume(resequencer.release())
            }
        }

        @Test
        func `Resequencer.next by hand`() {
            let resequencer = Resequencer<Swift.Int>(from: Self.first, window: Self.window)
            Self.record("Resequencer.next", expected: 0) {
                Benchmark.consume(resequencer.next)
            }
        }

        @Test
        func `Resequencer.count by hand`() {
            let resequencer = Resequencer<Swift.Int>(from: Self.first, window: Self.window)
            Self.record("Resequencer.count", expected: 0) {
                Benchmark.consume(resequencer.count)
            }
        }

        @Test
        func `Resequencer.isEmpty by hand`() {
            let resequencer = Resequencer<Swift.Int>(from: Self.first, window: Self.window)
            Self.record("Resequencer.isEmpty", expected: 0) {
                Benchmark.consume(resequencer.isEmpty)
            }
        }
    }
#endif
