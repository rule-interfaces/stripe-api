#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import JSON
    import Stripe
    import Testing

    extension Allocations {
        static let refundEvent: Stripe.Event? = {
            let body = #"{"id":"evt_2","object":"event","type":"payment_link.updated","created":1,"livemode":false,"pending_webhooks":1,"data":{"object":{"id":"plink_1"}}}"#
            do throws(Stripe.Webhook.Failure) { return try Stripe.Event(Array(body.utf8)) } catch { return nil }
        }()

        @Test
        func `Stripe.Event.kind reads the kind of the type`() {
            Self.record("Stripe.Event.kind", expected: 0) { Benchmark.consume(Self.refundEvent?.kind) }
        }

        @Test
        func `Stripe.Event.object(_:) reads the object as JSON`() {
            Self.record("Stripe.Event.object(_:)", expected: 0) {
                do throws(JSON.Error) { Benchmark.consume(try Self.refundEvent?.object(JSON.self)) } catch {}
            }
        }
    }
#endif
