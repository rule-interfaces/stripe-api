#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_10
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts10.WebhookEndpoints.List.route", expected: 3) { Benchmark.consume(StripeContracts10.WebhookEndpoints.List.route) }
            Self.record("StripeContracts10.WebhookEndpoints.Create.route", expected: 3) { Benchmark.consume(StripeContracts10.WebhookEndpoints.Create.route) }
            Self.record("StripeContracts10.WebhookEndpoints.Get.route", expected: 3) { Benchmark.consume(StripeContracts10.WebhookEndpoints.Get.route) }
            Self.record("StripeContracts10.WebhookEndpoints.Update.route", expected: 3) { Benchmark.consume(StripeContracts10.WebhookEndpoints.Update.route) }
            Self.record("StripeContracts10.WebhookEndpoints.Delete.route", expected: 3) { Benchmark.consume(StripeContracts10.WebhookEndpoints.Delete.route) }
        }
    }
#endif
