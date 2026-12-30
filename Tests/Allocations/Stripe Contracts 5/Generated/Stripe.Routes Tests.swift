#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts5.Issuing.Authorizations.List.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Authorizations.List.route) }
            Self.record("StripeContracts5.Issuing.Authorizations.Get.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Authorizations.Get.route) }
            Self.record("StripeContracts5.Issuing.Authorizations.Update.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Authorizations.Update.route) }
            Self.record("StripeContracts5.Issuing.Authorizations.Approve.route", expected: 3) { Benchmark.consume(StripeContracts5.Issuing.Authorizations.Approve.route) }
            Self.record("StripeContracts5.Issuing.Authorizations.Decline.route", expected: 3) { Benchmark.consume(StripeContracts5.Issuing.Authorizations.Decline.route) }
            Self.record("StripeContracts5.Issuing.Cardholders.List.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Cardholders.List.route) }
            Self.record("StripeContracts5.Issuing.Cardholders.Create.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Cardholders.Create.route) }
            Self.record("StripeContracts5.Issuing.Cardholders.Get.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Cardholders.Get.route) }
            Self.record("StripeContracts5.Issuing.Cardholders.Update.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Cardholders.Update.route) }
            Self.record("StripeContracts5.Issuing.Cards.List.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Cards.List.route) }
            Self.record("StripeContracts5.Issuing.Cards.Create.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Cards.Create.route) }
            Self.record("StripeContracts5.Issuing.Cards.Get.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Cards.Get.route) }
            Self.record("StripeContracts5.Issuing.Cards.Update.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Cards.Update.route) }
            Self.record("StripeContracts5.Issuing.Disputes.List.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Disputes.List.route) }
            Self.record("StripeContracts5.Issuing.Disputes.Create.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Disputes.Create.route) }
            Self.record("StripeContracts5.Issuing.Disputes.Get.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Disputes.Get.route) }
            Self.record("StripeContracts5.Issuing.Disputes.Update.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Disputes.Update.route) }
            Self.record("StripeContracts5.Issuing.Disputes.Submit.route", expected: 3) { Benchmark.consume(StripeContracts5.Issuing.Disputes.Submit.route) }
            Self.record("StripeContracts5.Issuing.PersonalizationDesigns.List.route", expected: 3) { Benchmark.consume(StripeContracts5.Issuing.PersonalizationDesigns.List.route) }
            Self.record("StripeContracts5.Issuing.PersonalizationDesigns.Create.route", expected: 3) { Benchmark.consume(StripeContracts5.Issuing.PersonalizationDesigns.Create.route) }
            Self.record("StripeContracts5.Issuing.PersonalizationDesigns.Get.route", expected: 3) { Benchmark.consume(StripeContracts5.Issuing.PersonalizationDesigns.Get.route) }
            Self.record("StripeContracts5.Issuing.PersonalizationDesigns.Update.route", expected: 3) { Benchmark.consume(StripeContracts5.Issuing.PersonalizationDesigns.Update.route) }
            Self.record("StripeContracts5.Issuing.PhysicalBundles.List.route", expected: 3) { Benchmark.consume(StripeContracts5.Issuing.PhysicalBundles.List.route) }
            Self.record("StripeContracts5.Issuing.PhysicalBundles.Get.route", expected: 3) { Benchmark.consume(StripeContracts5.Issuing.PhysicalBundles.Get.route) }
            Self.record("StripeContracts5.Issuing.Settlements.Get.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Settlements.Get.route) }
            Self.record("StripeContracts5.Issuing.Settlements.Update.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Settlements.Update.route) }
            Self.record("StripeContracts5.Issuing.Tokens.List.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Tokens.List.route) }
            Self.record("StripeContracts5.Issuing.Tokens.Get.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Tokens.Get.route) }
            Self.record("StripeContracts5.Issuing.Tokens.Update.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Tokens.Update.route) }
            Self.record("StripeContracts5.Issuing.Transactions.List.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Transactions.List.route) }
            Self.record("StripeContracts5.Issuing.Transactions.Get.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Transactions.Get.route) }
            Self.record("StripeContracts5.Issuing.Transactions.Update.route", expected: 2) { Benchmark.consume(StripeContracts5.Issuing.Transactions.Update.route) }
            Self.record("StripeContracts5.LinkAccountSessions.Create.route", expected: 3) { Benchmark.consume(StripeContracts5.LinkAccountSessions.Create.route) }
            Self.record("StripeContracts5.LinkAccountSessions.Get.route", expected: 3) { Benchmark.consume(StripeContracts5.LinkAccountSessions.Get.route) }
            Self.record("StripeContracts5.LinkedAccounts.Owners.List.route", expected: 3) { Benchmark.consume(StripeContracts5.LinkedAccounts.Owners.List.route) }
            Self.record("StripeContracts5.LinkedAccounts.List.route", expected: 2) { Benchmark.consume(StripeContracts5.LinkedAccounts.List.route) }
            Self.record("StripeContracts5.LinkedAccounts.Get.route", expected: 2) { Benchmark.consume(StripeContracts5.LinkedAccounts.Get.route) }
            Self.record("StripeContracts5.LinkedAccounts.Disconnect.route", expected: 3) { Benchmark.consume(StripeContracts5.LinkedAccounts.Disconnect.route) }
            Self.record("StripeContracts5.LinkedAccounts.Refresh.route", expected: 3) { Benchmark.consume(StripeContracts5.LinkedAccounts.Refresh.route) }
            Self.record("StripeContracts5.Mandates.Get.route", expected: 2) { Benchmark.consume(StripeContracts5.Mandates.Get.route) }
            Self.record("StripeContracts5.PaymentAttemptRecords.List.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentAttemptRecords.List.route) }
            Self.record("StripeContracts5.PaymentAttemptRecords.Get.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentAttemptRecords.Get.route) }
            Self.record("StripeContracts5.PaymentIntents.Search.List.route", expected: 2) { Benchmark.consume(StripeContracts5.PaymentIntents.Search.List.route) }
            Self.record("StripeContracts5.PaymentIntents.AmountDetailsLineItems.List.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentIntents.AmountDetailsLineItems.List.route) }
            Self.record("StripeContracts5.PaymentIntents.List.route", expected: 2) { Benchmark.consume(StripeContracts5.PaymentIntents.List.route) }
            Self.record("StripeContracts5.PaymentIntents.Create.route", expected: 2) { Benchmark.consume(StripeContracts5.PaymentIntents.Create.route) }
            Self.record("StripeContracts5.PaymentIntents.Get.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentIntents.Get.route) }
            Self.record("StripeContracts5.PaymentIntents.Update.route", expected: 2) { Benchmark.consume(StripeContracts5.PaymentIntents.Update.route) }
            Self.record("StripeContracts5.PaymentIntents.ApplyCustomerBalance.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentIntents.ApplyCustomerBalance.route) }
            Self.record("StripeContracts5.PaymentIntents.Cancel.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentIntents.Cancel.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StripeContracts5.PaymentIntents.Capture.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentIntents.Capture.route) }
            Self.record("StripeContracts5.PaymentIntents.Confirm.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentIntents.Confirm.route) }
            Self.record("StripeContracts5.PaymentIntents.IncrementAuthorization.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentIntents.IncrementAuthorization.route) }
            Self.record("StripeContracts5.PaymentIntents.VerifyMicrodeposits.route", expected: 3) { Benchmark.consume(StripeContracts5.PaymentIntents.VerifyMicrodeposits.route) }
        }
    }
#endif
