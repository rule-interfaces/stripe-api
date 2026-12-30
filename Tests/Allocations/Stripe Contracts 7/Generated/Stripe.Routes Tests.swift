#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_7
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts7.Refunds.List.route", expected: 2) { Benchmark.consume(StripeContracts7.Refunds.List.route) }
            Self.record("StripeContracts7.Refunds.Create.route", expected: 2) { Benchmark.consume(StripeContracts7.Refunds.Create.route) }
            Self.record("StripeContracts7.Refunds.Get.route", expected: 2) { Benchmark.consume(StripeContracts7.Refunds.Get.route) }
            Self.record("StripeContracts7.Refunds.Update.route", expected: 2) { Benchmark.consume(StripeContracts7.Refunds.Update.route) }
            Self.record("StripeContracts7.Refunds.Cancel.route", expected: 3) { Benchmark.consume(StripeContracts7.Refunds.Cancel.route) }
            Self.record("StripeContracts7.Reporting.ReportRuns.List.route", expected: 2) { Benchmark.consume(StripeContracts7.Reporting.ReportRuns.List.route) }
            Self.record("StripeContracts7.Reporting.ReportRuns.Create.route", expected: 2) { Benchmark.consume(StripeContracts7.Reporting.ReportRuns.Create.route) }
            Self.record("StripeContracts7.Reporting.ReportRuns.Get.route", expected: 2) { Benchmark.consume(StripeContracts7.Reporting.ReportRuns.Get.route) }
            Self.record("StripeContracts7.Reporting.ReportTypes.List.route", expected: 2) { Benchmark.consume(StripeContracts7.Reporting.ReportTypes.List.route) }
            Self.record("StripeContracts7.Reporting.ReportTypes.Get.route", expected: 2) { Benchmark.consume(StripeContracts7.Reporting.ReportTypes.Get.route) }
            Self.record("StripeContracts7.Reviews.List.route", expected: 2) { Benchmark.consume(StripeContracts7.Reviews.List.route) }
            Self.record("StripeContracts7.Reviews.Get.route", expected: 2) { Benchmark.consume(StripeContracts7.Reviews.Get.route) }
            Self.record("StripeContracts7.Reviews.Approve.route", expected: 3) { Benchmark.consume(StripeContracts7.Reviews.Approve.route) }
            Self.record("StripeContracts7.SetupAttempts.List.route", expected: 2) { Benchmark.consume(StripeContracts7.SetupAttempts.List.route) }
            Self.record("StripeContracts7.SetupIntents.List.route", expected: 2) { Benchmark.consume(StripeContracts7.SetupIntents.List.route) }
            Self.record("StripeContracts7.SetupIntents.Create.route", expected: 2) { Benchmark.consume(StripeContracts7.SetupIntents.Create.route) }
            Self.record("StripeContracts7.SetupIntents.Get.route", expected: 2) { Benchmark.consume(StripeContracts7.SetupIntents.Get.route) }
            Self.record("StripeContracts7.SetupIntents.Update.route", expected: 2) { Benchmark.consume(StripeContracts7.SetupIntents.Update.route) }
            Self.record("StripeContracts7.SetupIntents.Cancel.route", expected: 3) { Benchmark.consume(StripeContracts7.SetupIntents.Cancel.route) }
            Self.record("StripeContracts7.SetupIntents.Confirm.route", expected: 3) { Benchmark.consume(StripeContracts7.SetupIntents.Confirm.route) }
            Self.record("StripeContracts7.SetupIntents.VerifyMicrodeposits.route", expected: 3) { Benchmark.consume(StripeContracts7.SetupIntents.VerifyMicrodeposits.route) }
            Self.record("StripeContracts7.ShippingRates.List.route", expected: 2) { Benchmark.consume(StripeContracts7.ShippingRates.List.route) }
            Self.record("StripeContracts7.ShippingRates.Create.route", expected: 2) { Benchmark.consume(StripeContracts7.ShippingRates.Create.route) }
            Self.record("StripeContracts7.ShippingRates.Get.route", expected: 2) { Benchmark.consume(StripeContracts7.ShippingRates.Get.route) }
            Self.record("StripeContracts7.ShippingRates.Update.route", expected: 2) { Benchmark.consume(StripeContracts7.ShippingRates.Update.route) }
            Self.record("StripeContracts7.Sigma.SavedQueries.Update.route", expected: 2) { Benchmark.consume(StripeContracts7.Sigma.SavedQueries.Update.route) }
            Self.record("StripeContracts7.Sigma.ScheduledQueryRuns.List.route", expected: 3) { Benchmark.consume(StripeContracts7.Sigma.ScheduledQueryRuns.List.route) }
            Self.record("StripeContracts7.Sigma.ScheduledQueryRuns.Get.route", expected: 3) { Benchmark.consume(StripeContracts7.Sigma.ScheduledQueryRuns.Get.route) }
            Self.record("StripeContracts7.Sources.MandateNotifications.Get.route", expected: 3) { Benchmark.consume(StripeContracts7.Sources.MandateNotifications.Get.route) }
            Self.record("StripeContracts7.Sources.SourceTransactions.List.route", expected: 3) { Benchmark.consume(StripeContracts7.Sources.SourceTransactions.List.route) }
            Self.record("StripeContracts7.Sources.SourceTransactions.Get.route", expected: 3) { Benchmark.consume(StripeContracts7.Sources.SourceTransactions.Get.route) }
            Self.record("StripeContracts7.Sources.Create.route", expected: 2) { Benchmark.consume(StripeContracts7.Sources.Create.route) }
            Self.record("StripeContracts7.Sources.Get.route", expected: 2) { Benchmark.consume(StripeContracts7.Sources.Get.route) }
            Self.record("StripeContracts7.Sources.Update.route", expected: 2) { Benchmark.consume(StripeContracts7.Sources.Update.route) }
            Self.record("StripeContracts7.Sources.Verify.route", expected: 3) { Benchmark.consume(StripeContracts7.Sources.Verify.route) }
            Self.record("StripeContracts7.SubscriptionItems.List.route", expected: 3) { Benchmark.consume(StripeContracts7.SubscriptionItems.List.route) }
            Self.record("StripeContracts7.SubscriptionItems.Create.route", expected: 3) { Benchmark.consume(StripeContracts7.SubscriptionItems.Create.route) }
            Self.record("StripeContracts7.SubscriptionItems.Get.route", expected: 3) { Benchmark.consume(StripeContracts7.SubscriptionItems.Get.route) }
            Self.record("StripeContracts7.SubscriptionItems.Update.route", expected: 3) { Benchmark.consume(StripeContracts7.SubscriptionItems.Update.route) }
            Self.record("StripeContracts7.SubscriptionItems.Delete.route", expected: 3) { Benchmark.consume(StripeContracts7.SubscriptionItems.Delete.route) }
            Self.record("StripeContracts7.SubscriptionSchedules.List.route", expected: 3) { Benchmark.consume(StripeContracts7.SubscriptionSchedules.List.route) }
            Self.record("StripeContracts7.SubscriptionSchedules.Create.route", expected: 3) { Benchmark.consume(StripeContracts7.SubscriptionSchedules.Create.route) }
            Self.record("StripeContracts7.SubscriptionSchedules.Get.route", expected: 3) { Benchmark.consume(StripeContracts7.SubscriptionSchedules.Get.route) }
            Self.record("StripeContracts7.SubscriptionSchedules.Update.route", expected: 3) { Benchmark.consume(StripeContracts7.SubscriptionSchedules.Update.route) }
            Self.record("StripeContracts7.SubscriptionSchedules.Cancel.route", expected: 4) { Benchmark.consume(StripeContracts7.SubscriptionSchedules.Cancel.route) }
            Self.record("StripeContracts7.SubscriptionSchedules.Release.route", expected: 4) { Benchmark.consume(StripeContracts7.SubscriptionSchedules.Release.route) }
            Self.record("StripeContracts7.Subscriptions.Search.List.route", expected: 2) { Benchmark.consume(StripeContracts7.Subscriptions.Search.List.route) }
            Self.record("StripeContracts7.Subscriptions.Discount.Delete.route", expected: 3) { Benchmark.consume(StripeContracts7.Subscriptions.Discount.Delete.route) }
            Self.record("StripeContracts7.Subscriptions.List.route", expected: 2) { Benchmark.consume(StripeContracts7.Subscriptions.List.route) }
            Self.record("StripeContracts7.Subscriptions.Create.route", expected: 2) { Benchmark.consume(StripeContracts7.Subscriptions.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StripeContracts7.Subscriptions.Migrate.route", expected: 3) { Benchmark.consume(StripeContracts7.Subscriptions.Migrate.route) }
            Self.record("StripeContracts7.Subscriptions.Pause.route", expected: 3) { Benchmark.consume(StripeContracts7.Subscriptions.Pause.route) }
            Self.record("StripeContracts7.Subscriptions.Resume.route", expected: 3) { Benchmark.consume(StripeContracts7.Subscriptions.Resume.route) }
            Self.record("StripeContracts7.Subscriptions.Get.route", expected: 3) { Benchmark.consume(StripeContracts7.Subscriptions.Get.route) }
            Self.record("StripeContracts7.Subscriptions.Update.route", expected: 2) { Benchmark.consume(StripeContracts7.Subscriptions.Update.route) }
            Self.record("StripeContracts7.Subscriptions.Delete.route", expected: 2) { Benchmark.consume(StripeContracts7.Subscriptions.Delete.route) }
        }
    }
#endif
