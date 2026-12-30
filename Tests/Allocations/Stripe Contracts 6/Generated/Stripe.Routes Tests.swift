#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts6.PaymentLinks.LineItems.List.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentLinks.LineItems.List.route) }
            Self.record("StripeContracts6.PaymentLinks.List.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentLinks.List.route) }
            Self.record("StripeContracts6.PaymentLinks.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentLinks.Create.route) }
            Self.record("StripeContracts6.PaymentLinks.Get.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentLinks.Get.route) }
            Self.record("StripeContracts6.PaymentLinks.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentLinks.Update.route) }
            Self.record("StripeContracts6.PaymentMethodConfigurations.List.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethodConfigurations.List.route) }
            Self.record("StripeContracts6.PaymentMethodConfigurations.Create.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethodConfigurations.Create.route) }
            Self.record("StripeContracts6.PaymentMethodConfigurations.Get.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethodConfigurations.Get.route) }
            Self.record("StripeContracts6.PaymentMethodConfigurations.Update.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethodConfigurations.Update.route) }
            Self.record("StripeContracts6.PaymentMethodDomains.List.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethodDomains.List.route) }
            Self.record("StripeContracts6.PaymentMethodDomains.Create.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethodDomains.Create.route) }
            Self.record("StripeContracts6.PaymentMethodDomains.Get.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethodDomains.Get.route) }
            Self.record("StripeContracts6.PaymentMethodDomains.Update.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethodDomains.Update.route) }
            Self.record("StripeContracts6.PaymentMethodDomains.Validate.route", expected: 4) { Benchmark.consume(StripeContracts6.PaymentMethodDomains.Validate.route) }
            Self.record("StripeContracts6.PaymentMethods.List.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentMethods.List.route) }
            Self.record("StripeContracts6.PaymentMethods.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentMethods.Create.route) }
            Self.record("StripeContracts6.PaymentMethods.Get.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentMethods.Get.route) }
            Self.record("StripeContracts6.PaymentMethods.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentMethods.Update.route) }
            Self.record("StripeContracts6.PaymentMethods.Attach.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethods.Attach.route) }
            Self.record("StripeContracts6.PaymentMethods.Detach.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentMethods.Detach.route) }
            Self.record("StripeContracts6.PaymentRecords.ReportPayment.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentRecords.ReportPayment.Create.route) }
            Self.record("StripeContracts6.PaymentRecords.List.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentRecords.List.route) }
            Self.record("StripeContracts6.PaymentRecords.Get.route", expected: 2) { Benchmark.consume(StripeContracts6.PaymentRecords.Get.route) }
            Self.record("StripeContracts6.PaymentRecords.ReportPaymentAttempt.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentRecords.ReportPaymentAttempt.route) }
            Self.record("StripeContracts6.PaymentRecords.ReportPaymentAttemptCanceled.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentRecords.ReportPaymentAttemptCanceled.route) }
            Self.record("StripeContracts6.PaymentRecords.ReportPaymentAttemptFailed.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentRecords.ReportPaymentAttemptFailed.route) }
            Self.record("StripeContracts6.PaymentRecords.ReportPaymentAttemptGuaranteed.route", expected: 3) {
                Benchmark.consume(StripeContracts6.PaymentRecords.ReportPaymentAttemptGuaranteed.route)
            }
            Self.record("StripeContracts6.PaymentRecords.ReportPaymentAttemptInformational.route", expected: 3) {
                Benchmark.consume(StripeContracts6.PaymentRecords.ReportPaymentAttemptInformational.route)
            }
            Self.record("StripeContracts6.PaymentRecords.ReportRefund.route", expected: 3) { Benchmark.consume(StripeContracts6.PaymentRecords.ReportRefund.route) }
            Self.record("StripeContracts6.Payouts.List.route", expected: 2) { Benchmark.consume(StripeContracts6.Payouts.List.route) }
            Self.record("StripeContracts6.Payouts.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.Payouts.Create.route) }
            Self.record("StripeContracts6.Payouts.Get.route", expected: 2) { Benchmark.consume(StripeContracts6.Payouts.Get.route) }
            Self.record("StripeContracts6.Payouts.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.Payouts.Update.route) }
            Self.record("StripeContracts6.Payouts.Cancel.route", expected: 3) { Benchmark.consume(StripeContracts6.Payouts.Cancel.route) }
            Self.record("StripeContracts6.Payouts.Reverse.route", expected: 3) { Benchmark.consume(StripeContracts6.Payouts.Reverse.route) }
            Self.record("StripeContracts6.Plans.List.route", expected: 2) { Benchmark.consume(StripeContracts6.Plans.List.route) }
            Self.record("StripeContracts6.Plans.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.Plans.Create.route) }
            Self.record("StripeContracts6.Plans.Get.route", expected: 2) { Benchmark.consume(StripeContracts6.Plans.Get.route) }
            Self.record("StripeContracts6.Plans.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.Plans.Update.route) }
            Self.record("StripeContracts6.Plans.Delete.route", expected: 2) { Benchmark.consume(StripeContracts6.Plans.Delete.route) }
            Self.record("StripeContracts6.Prices.Search.List.route", expected: 2) { Benchmark.consume(StripeContracts6.Prices.Search.List.route) }
            Self.record("StripeContracts6.Prices.List.route", expected: 2) { Benchmark.consume(StripeContracts6.Prices.List.route) }
            Self.record("StripeContracts6.Prices.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.Prices.Create.route) }
            Self.record("StripeContracts6.Prices.Get.route", expected: 3) { Benchmark.consume(StripeContracts6.Prices.Get.route) }
            Self.record("StripeContracts6.Prices.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.Prices.Update.route) }
            Self.record("StripeContracts6.ProductCatalog.TrialOffers.List.route", expected: 2) { Benchmark.consume(StripeContracts6.ProductCatalog.TrialOffers.List.route) }
            Self.record("StripeContracts6.ProductCatalog.TrialOffers.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.ProductCatalog.TrialOffers.Create.route) }
            Self.record("StripeContracts6.ProductCatalog.TrialOffers.Get.route", expected: 2) { Benchmark.consume(StripeContracts6.ProductCatalog.TrialOffers.Get.route) }
            Self.record("StripeContracts6.ProductCatalog.TrialOffers.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.ProductCatalog.TrialOffers.Update.route) }
            Self.record("StripeContracts6.Products.Search.List.route", expected: 2) { Benchmark.consume(StripeContracts6.Products.Search.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StripeContracts6.Products.Features.List.route", expected: 3) { Benchmark.consume(StripeContracts6.Products.Features.List.route) }
            Self.record("StripeContracts6.Products.Features.Create.route", expected: 3) { Benchmark.consume(StripeContracts6.Products.Features.Create.route) }
            Self.record("StripeContracts6.Products.Features.Get.route", expected: 3) { Benchmark.consume(StripeContracts6.Products.Features.Get.route) }
            Self.record("StripeContracts6.Products.Features.Delete.route", expected: 3) { Benchmark.consume(StripeContracts6.Products.Features.Delete.route) }
            Self.record("StripeContracts6.Products.List.route", expected: 2) { Benchmark.consume(StripeContracts6.Products.List.route) }
            Self.record("StripeContracts6.Products.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.Products.Create.route) }
            Self.record("StripeContracts6.Products.Get.route", expected: 3) { Benchmark.consume(StripeContracts6.Products.Get.route) }
            Self.record("StripeContracts6.Products.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.Products.Update.route) }
            Self.record("StripeContracts6.Products.Delete.route", expected: 2) { Benchmark.consume(StripeContracts6.Products.Delete.route) }
            Self.record("StripeContracts6.PromotionCodes.List.route", expected: 2) { Benchmark.consume(StripeContracts6.PromotionCodes.List.route) }
            Self.record("StripeContracts6.PromotionCodes.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.PromotionCodes.Create.route) }
            Self.record("StripeContracts6.PromotionCodes.Get.route", expected: 2) { Benchmark.consume(StripeContracts6.PromotionCodes.Get.route) }
            Self.record("StripeContracts6.PromotionCodes.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.PromotionCodes.Update.route) }
            Self.record("StripeContracts6.Quotes.ComputedUpfrontLineItems.List.route", expected: 3) { Benchmark.consume(StripeContracts6.Quotes.ComputedUpfrontLineItems.List.route) }
            Self.record("StripeContracts6.Quotes.LineItems.List.route", expected: 3) { Benchmark.consume(StripeContracts6.Quotes.LineItems.List.route) }
            Self.record("StripeContracts6.Quotes.Pdf.Get.route", expected: 3) { Benchmark.consume(StripeContracts6.Quotes.Pdf.Get.route) }
            Self.record("StripeContracts6.Quotes.List.route", expected: 2) { Benchmark.consume(StripeContracts6.Quotes.List.route) }
            Self.record("StripeContracts6.Quotes.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.Quotes.Create.route) }
            Self.record("StripeContracts6.Quotes.Get.route", expected: 2) { Benchmark.consume(StripeContracts6.Quotes.Get.route) }
            Self.record("StripeContracts6.Quotes.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.Quotes.Update.route) }
            Self.record("StripeContracts6.Quotes.Accept.route", expected: 3) { Benchmark.consume(StripeContracts6.Quotes.Accept.route) }
            Self.record("StripeContracts6.Quotes.Cancel.route", expected: 3) { Benchmark.consume(StripeContracts6.Quotes.Cancel.route) }
            Self.record("StripeContracts6.Quotes.Finalize.route", expected: 3) { Benchmark.consume(StripeContracts6.Quotes.Finalize.route) }
            Self.record("StripeContracts6.Radar.EarlyFraudWarnings.List.route", expected: 3) { Benchmark.consume(StripeContracts6.Radar.EarlyFraudWarnings.List.route) }
            Self.record("StripeContracts6.Radar.EarlyFraudWarnings.Get.route", expected: 3) { Benchmark.consume(StripeContracts6.Radar.EarlyFraudWarnings.Get.route) }
            Self.record("StripeContracts6.Radar.PaymentEvaluations.Create.route", expected: 3) { Benchmark.consume(StripeContracts6.Radar.PaymentEvaluations.Create.route) }
            Self.record("StripeContracts6.Radar.ValueListItems.List.route", expected: 3) { Benchmark.consume(StripeContracts6.Radar.ValueListItems.List.route) }
            Self.record("StripeContracts6.Radar.ValueListItems.Create.route", expected: 3) { Benchmark.consume(StripeContracts6.Radar.ValueListItems.Create.route) }
            Self.record("StripeContracts6.Radar.ValueListItems.Get.route", expected: 3) { Benchmark.consume(StripeContracts6.Radar.ValueListItems.Get.route) }
            Self.record("StripeContracts6.Radar.ValueListItems.Delete.route", expected: 3) { Benchmark.consume(StripeContracts6.Radar.ValueListItems.Delete.route) }
            Self.record("StripeContracts6.Radar.ValueLists.List.route", expected: 2) { Benchmark.consume(StripeContracts6.Radar.ValueLists.List.route) }
            Self.record("StripeContracts6.Radar.ValueLists.Create.route", expected: 2) { Benchmark.consume(StripeContracts6.Radar.ValueLists.Create.route) }
            Self.record("StripeContracts6.Radar.ValueLists.Get.route", expected: 2) { Benchmark.consume(StripeContracts6.Radar.ValueLists.Get.route) }
            Self.record("StripeContracts6.Radar.ValueLists.Update.route", expected: 2) { Benchmark.consume(StripeContracts6.Radar.ValueLists.Update.route) }
            Self.record("StripeContracts6.Radar.ValueLists.Delete.route", expected: 2) { Benchmark.consume(StripeContracts6.Radar.ValueLists.Delete.route) }
        }
    }
#endif
