#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts3.BillingPortal.Configurations.List.route", expected: 2) { Benchmark.consume(StripeContracts3.BillingPortal.Configurations.List.route) }
            Self.record("StripeContracts3.BillingPortal.Configurations.Create.route", expected: 2) { Benchmark.consume(StripeContracts3.BillingPortal.Configurations.Create.route) }
            Self.record("StripeContracts3.BillingPortal.Configurations.Get.route", expected: 2) { Benchmark.consume(StripeContracts3.BillingPortal.Configurations.Get.route) }
            Self.record("StripeContracts3.BillingPortal.Configurations.Update.route", expected: 2) { Benchmark.consume(StripeContracts3.BillingPortal.Configurations.Update.route) }
            Self.record("StripeContracts3.BillingPortal.Sessions.Create.route", expected: 2) { Benchmark.consume(StripeContracts3.BillingPortal.Sessions.Create.route) }
            Self.record("StripeContracts3.Charges.Search.List.route", expected: 2) { Benchmark.consume(StripeContracts3.Charges.Search.List.route) }
            Self.record("StripeContracts3.Charges.Dispute.Close.Create.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Dispute.Close.Create.route) }
            Self.record("StripeContracts3.Charges.Dispute.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Dispute.Get.route) }
            Self.record("StripeContracts3.Charges.Dispute.Update.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Dispute.Update.route) }
            Self.record("StripeContracts3.Charges.Refunds.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Refunds.List.route) }
            Self.record("StripeContracts3.Charges.Refunds.Create.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Refunds.Create.route) }
            Self.record("StripeContracts3.Charges.Refunds.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Refunds.Get.route) }
            Self.record("StripeContracts3.Charges.Refunds.Update.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Refunds.Update.route) }
            Self.record("StripeContracts3.Charges.List.route", expected: 2) { Benchmark.consume(StripeContracts3.Charges.List.route) }
            Self.record("StripeContracts3.Charges.Create.route", expected: 2) { Benchmark.consume(StripeContracts3.Charges.Create.route) }
            Self.record("StripeContracts3.Charges.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Get.route) }
            Self.record("StripeContracts3.Charges.Update.route", expected: 2) { Benchmark.consume(StripeContracts3.Charges.Update.route) }
            Self.record("StripeContracts3.Charges.Capture.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Capture.route) }
            Self.record("StripeContracts3.Charges.Refund.route", expected: 3) { Benchmark.consume(StripeContracts3.Charges.Refund.route) }
            Self.record("StripeContracts3.Checkout.Sessions.LineItems.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Checkout.Sessions.LineItems.List.route) }
            Self.record("StripeContracts3.Checkout.Sessions.List.route", expected: 2) { Benchmark.consume(StripeContracts3.Checkout.Sessions.List.route) }
            Self.record("StripeContracts3.Checkout.Sessions.Create.route", expected: 2) { Benchmark.consume(StripeContracts3.Checkout.Sessions.Create.route) }
            Self.record("StripeContracts3.Checkout.Sessions.Get.route", expected: 2) { Benchmark.consume(StripeContracts3.Checkout.Sessions.Get.route) }
            Self.record("StripeContracts3.Checkout.Sessions.Update.route", expected: 2) { Benchmark.consume(StripeContracts3.Checkout.Sessions.Update.route) }
            Self.record("StripeContracts3.Checkout.Sessions.Expire.route", expected: 3) { Benchmark.consume(StripeContracts3.Checkout.Sessions.Expire.route) }
            Self.record("StripeContracts3.Climate.Orders.List.route", expected: 2) { Benchmark.consume(StripeContracts3.Climate.Orders.List.route) }
            Self.record("StripeContracts3.Climate.Orders.Create.route", expected: 2) { Benchmark.consume(StripeContracts3.Climate.Orders.Create.route) }
            Self.record("StripeContracts3.Climate.Orders.Get.route", expected: 2) { Benchmark.consume(StripeContracts3.Climate.Orders.Get.route) }
            Self.record("StripeContracts3.Climate.Orders.Update.route", expected: 2) { Benchmark.consume(StripeContracts3.Climate.Orders.Update.route) }
            Self.record("StripeContracts3.Climate.Orders.Cancel.route", expected: 3) { Benchmark.consume(StripeContracts3.Climate.Orders.Cancel.route) }
            Self.record("StripeContracts3.Climate.Products.List.route", expected: 2) { Benchmark.consume(StripeContracts3.Climate.Products.List.route) }
            Self.record("StripeContracts3.Climate.Products.Get.route", expected: 2) { Benchmark.consume(StripeContracts3.Climate.Products.Get.route) }
            Self.record("StripeContracts3.Climate.Suppliers.List.route", expected: 2) { Benchmark.consume(StripeContracts3.Climate.Suppliers.List.route) }
            Self.record("StripeContracts3.Climate.Suppliers.Get.route", expected: 2) { Benchmark.consume(StripeContracts3.Climate.Suppliers.Get.route) }
            Self.record("StripeContracts3.ConfirmationTokens.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.ConfirmationTokens.Get.route) }
            Self.record("StripeContracts3.CountrySpecs.List.route", expected: 2) { Benchmark.consume(StripeContracts3.CountrySpecs.List.route) }
            Self.record("StripeContracts3.CountrySpecs.Get.route", expected: 2) { Benchmark.consume(StripeContracts3.CountrySpecs.Get.route) }
            Self.record("StripeContracts3.Coupons.List.route", expected: 2) { Benchmark.consume(StripeContracts3.Coupons.List.route) }
            Self.record("StripeContracts3.Coupons.Create.route", expected: 2) { Benchmark.consume(StripeContracts3.Coupons.Create.route) }
            Self.record("StripeContracts3.Coupons.Get.route", expected: 2) { Benchmark.consume(StripeContracts3.Coupons.Get.route) }
            Self.record("StripeContracts3.Coupons.Update.route", expected: 2) { Benchmark.consume(StripeContracts3.Coupons.Update.route) }
            Self.record("StripeContracts3.Coupons.Delete.route", expected: 2) { Benchmark.consume(StripeContracts3.Coupons.Delete.route) }
            Self.record("StripeContracts3.CreditNotes.Preview.Lines.List.route", expected: 2) { Benchmark.consume(StripeContracts3.CreditNotes.Preview.Lines.List.route) }
            Self.record("StripeContracts3.CreditNotes.Preview.Get.route", expected: 2) { Benchmark.consume(StripeContracts3.CreditNotes.Preview.Get.route) }
            Self.record("StripeContracts3.CreditNotes.Lines.List.route", expected: 4) { Benchmark.consume(StripeContracts3.CreditNotes.Lines.List.route) }
            Self.record("StripeContracts3.CreditNotes.List.route", expected: 2) { Benchmark.consume(StripeContracts3.CreditNotes.List.route) }
            Self.record("StripeContracts3.CreditNotes.Create.route", expected: 2) { Benchmark.consume(StripeContracts3.CreditNotes.Create.route) }
            Self.record("StripeContracts3.CreditNotes.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.CreditNotes.Get.route) }
            Self.record("StripeContracts3.CreditNotes.Update.route", expected: 2) { Benchmark.consume(StripeContracts3.CreditNotes.Update.route) }
            Self.record("StripeContracts3.CreditNotes.Void.route", expected: 3) { Benchmark.consume(StripeContracts3.CreditNotes.Void.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StripeContracts3.CustomerSessions.Create.route", expected: 3) { Benchmark.consume(StripeContracts3.CustomerSessions.Create.route) }
            Self.record("StripeContracts3.Customers.Search.List.route", expected: 2) { Benchmark.consume(StripeContracts3.Customers.Search.List.route) }
            Self.record("StripeContracts3.Customers.BalanceTransactions.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.BalanceTransactions.List.route) }
            Self.record("StripeContracts3.Customers.BalanceTransactions.Create.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.BalanceTransactions.Create.route) }
            Self.record("StripeContracts3.Customers.BalanceTransactions.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.BalanceTransactions.Get.route) }
            Self.record("StripeContracts3.Customers.BalanceTransactions.Update.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.BalanceTransactions.Update.route) }
            Self.record("StripeContracts3.Customers.BankAccounts.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.BankAccounts.List.route) }
            Self.record("StripeContracts3.Customers.BankAccounts.Create.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.BankAccounts.Create.route) }
            Self.record("StripeContracts3.Customers.BankAccounts.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.BankAccounts.Get.route) }
            Self.record("StripeContracts3.Customers.BankAccounts.Update.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.BankAccounts.Update.route) }
            Self.record("StripeContracts3.Customers.BankAccounts.Delete.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.BankAccounts.Delete.route) }
            Self.record("StripeContracts3.Customers.BankAccounts.Verify.route", expected: 4) { Benchmark.consume(StripeContracts3.Customers.BankAccounts.Verify.route) }
            Self.record("StripeContracts3.Customers.Cards.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Cards.List.route) }
            Self.record("StripeContracts3.Customers.Cards.Create.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Cards.Create.route) }
            Self.record("StripeContracts3.Customers.Cards.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Cards.Get.route) }
            Self.record("StripeContracts3.Customers.Cards.Update.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Cards.Update.route) }
            Self.record("StripeContracts3.Customers.Cards.Delete.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Cards.Delete.route) }
            Self.record("StripeContracts3.Customers.CashBalance.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.CashBalance.Get.route) }
            Self.record("StripeContracts3.Customers.CashBalance.Update.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.CashBalance.Update.route) }
            Self.record("StripeContracts3.Customers.CashBalanceTransactions.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.CashBalanceTransactions.List.route) }
            Self.record("StripeContracts3.Customers.CashBalanceTransactions.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.CashBalanceTransactions.Get.route) }
            Self.record("StripeContracts3.Customers.Discount.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Discount.Get.route) }
            Self.record("StripeContracts3.Customers.Discount.Delete.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Discount.Delete.route) }
            Self.record("StripeContracts3.Customers.PaymentMethods.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.PaymentMethods.List.route) }
            Self.record("StripeContracts3.Customers.PaymentMethods.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.PaymentMethods.Get.route) }
            Self.record("StripeContracts3.Customers.Sources.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Sources.List.route) }
            Self.record("StripeContracts3.Customers.Sources.Create.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Sources.Create.route) }
            Self.record("StripeContracts3.Customers.Sources.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Sources.Get.route) }
            Self.record("StripeContracts3.Customers.Sources.Update.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Sources.Update.route) }
            Self.record("StripeContracts3.Customers.Sources.Delete.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Sources.Delete.route) }
            Self.record("StripeContracts3.Customers.Sources.Verify.route", expected: 4) { Benchmark.consume(StripeContracts3.Customers.Sources.Verify.route) }
            Self.record("StripeContracts3.Customers.Subscriptions.Discount.Get.route", expected: 4) { Benchmark.consume(StripeContracts3.Customers.Subscriptions.Discount.Get.route) }
            Self.record("StripeContracts3.Customers.Subscriptions.Discount.Delete.route", expected: 4) { Benchmark.consume(StripeContracts3.Customers.Subscriptions.Discount.Delete.route) }
            Self.record("StripeContracts3.Customers.Subscriptions.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Subscriptions.List.route) }
            Self.record("StripeContracts3.Customers.Subscriptions.Create.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Subscriptions.Create.route) }
            Self.record("StripeContracts3.Customers.Subscriptions.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Subscriptions.Get.route) }
            Self.record("StripeContracts3.Customers.Subscriptions.Update.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Subscriptions.Update.route) }
            Self.record("StripeContracts3.Customers.Subscriptions.Delete.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Subscriptions.Delete.route) }
            Self.record("StripeContracts3.Customers.TaxIds.List.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.TaxIds.List.route) }
            Self.record("StripeContracts3.Customers.TaxIds.Create.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.TaxIds.Create.route) }
            Self.record("StripeContracts3.Customers.TaxIds.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.TaxIds.Get.route) }
            Self.record("StripeContracts3.Customers.TaxIds.Delete.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.TaxIds.Delete.route) }
            Self.record("StripeContracts3.Customers.List.route", expected: 2) { Benchmark.consume(StripeContracts3.Customers.List.route) }
            Self.record("StripeContracts3.Customers.Create.route", expected: 2) { Benchmark.consume(StripeContracts3.Customers.Create.route) }
            Self.record("StripeContracts3.Customers.Get.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.Get.route) }
            Self.record("StripeContracts3.Customers.Update.route", expected: 2) { Benchmark.consume(StripeContracts3.Customers.Update.route) }
            Self.record("StripeContracts3.Customers.Delete.route", expected: 2) { Benchmark.consume(StripeContracts3.Customers.Delete.route) }
            Self.record("StripeContracts3.Customers.FundingInstructions.route", expected: 3) { Benchmark.consume(StripeContracts3.Customers.FundingInstructions.route) }
        }
    }
#endif
