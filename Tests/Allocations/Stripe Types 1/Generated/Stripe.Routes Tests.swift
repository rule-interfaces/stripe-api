#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Stripe_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Stripe.Change.Fields.shape", expected: 2) { Benchmark.consume(Stripe.Change<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Stripe.Change.Fields.shape(in:)", expected: 2) { Benchmark.consume(Stripe.Change<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Stripe.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Stripe.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Stripe.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Stripe.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Stripe.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Stripe.Looped.init(_:)", expected: 1) { Benchmark.consume(Stripe.Looped<Swift.Int64>(1)) }
            Self.record("Stripe.Indirect.init(_:)", expected: 1) { Benchmark.consume(Stripe.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Stripe.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Stripe.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Stripe.Indirect<Swift.Int64>.coder
                let value = Stripe.Indirect<Swift.Int64>(1)
                var buffer = Stripe.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Stripe.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
