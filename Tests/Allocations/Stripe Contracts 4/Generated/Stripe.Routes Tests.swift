#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts4.Disputes.List.route", expected: 2) { Benchmark.consume(StripeContracts4.Disputes.List.route) }
            Self.record("StripeContracts4.Disputes.Get.route", expected: 2) { Benchmark.consume(StripeContracts4.Disputes.Get.route) }
            Self.record("StripeContracts4.Disputes.Update.route", expected: 2) { Benchmark.consume(StripeContracts4.Disputes.Update.route) }
            Self.record("StripeContracts4.Disputes.Close.route", expected: 3) { Benchmark.consume(StripeContracts4.Disputes.Close.route) }
            Self.record("StripeContracts4.Entitlements.ActiveEntitlements.List.route", expected: 3) { Benchmark.consume(StripeContracts4.Entitlements.ActiveEntitlements.List.route) }
            Self.record("StripeContracts4.Entitlements.ActiveEntitlements.Get.route", expected: 3) { Benchmark.consume(StripeContracts4.Entitlements.ActiveEntitlements.Get.route) }
            Self.record("StripeContracts4.Entitlements.Features.List.route", expected: 2) { Benchmark.consume(StripeContracts4.Entitlements.Features.List.route) }
            Self.record("StripeContracts4.Entitlements.Features.Create.route", expected: 2) { Benchmark.consume(StripeContracts4.Entitlements.Features.Create.route) }
            Self.record("StripeContracts4.Entitlements.Features.Get.route", expected: 2) { Benchmark.consume(StripeContracts4.Entitlements.Features.Get.route) }
            Self.record("StripeContracts4.Entitlements.Features.Update.route", expected: 2) { Benchmark.consume(StripeContracts4.Entitlements.Features.Update.route) }
            Self.record("StripeContracts4.EphemeralKeys.Create.route", expected: 2) { Benchmark.consume(StripeContracts4.EphemeralKeys.Create.route) }
            Self.record("StripeContracts4.EphemeralKeys.Delete.route", expected: 2) { Benchmark.consume(StripeContracts4.EphemeralKeys.Delete.route) }
            Self.record("StripeContracts4.Events.List.route", expected: 2) { Benchmark.consume(StripeContracts4.Events.List.route) }
            Self.record("StripeContracts4.Events.Get.route", expected: 2) { Benchmark.consume(StripeContracts4.Events.Get.route) }
            Self.record("StripeContracts4.ExchangeRates.List.route", expected: 2) { Benchmark.consume(StripeContracts4.ExchangeRates.List.route) }
            Self.record("StripeContracts4.ExchangeRates.Get.route", expected: 2) { Benchmark.consume(StripeContracts4.ExchangeRates.Get.route) }
            Self.record("StripeContracts4.ExternalAccounts.Update.route", expected: 3) { Benchmark.consume(StripeContracts4.ExternalAccounts.Update.route) }
            Self.record("StripeContracts4.FileLinks.List.route", expected: 2) { Benchmark.consume(StripeContracts4.FileLinks.List.route) }
            Self.record("StripeContracts4.FileLinks.Create.route", expected: 2) { Benchmark.consume(StripeContracts4.FileLinks.Create.route) }
            Self.record("StripeContracts4.FileLinks.Get.route", expected: 2) { Benchmark.consume(StripeContracts4.FileLinks.Get.route) }
            Self.record("StripeContracts4.FileLinks.Update.route", expected: 2) { Benchmark.consume(StripeContracts4.FileLinks.Update.route) }
            Self.record("StripeContracts4.Files.List.route", expected: 2) { Benchmark.consume(StripeContracts4.Files.List.route) }
            Self.record("StripeContracts4.Files.Create.route", expected: 2) { Benchmark.consume(StripeContracts4.Files.Create.route) }
            Self.record("StripeContracts4.Files.Get.route", expected: 2) { Benchmark.consume(StripeContracts4.Files.Get.route) }
            Self.record("StripeContracts4.FinancialConnections.Accounts.Owners.List.route", expected: 4) { Benchmark.consume(StripeContracts4.FinancialConnections.Accounts.Owners.List.route) }
            Self.record("StripeContracts4.FinancialConnections.Accounts.List.route", expected: 3) { Benchmark.consume(StripeContracts4.FinancialConnections.Accounts.List.route) }
            Self.record("StripeContracts4.FinancialConnections.Accounts.Get.route", expected: 3) { Benchmark.consume(StripeContracts4.FinancialConnections.Accounts.Get.route) }
            Self.record("StripeContracts4.FinancialConnections.Accounts.Disconnect.route", expected: 4) { Benchmark.consume(StripeContracts4.FinancialConnections.Accounts.Disconnect.route) }
            Self.record("StripeContracts4.FinancialConnections.Accounts.Refresh.route", expected: 4) { Benchmark.consume(StripeContracts4.FinancialConnections.Accounts.Refresh.route) }
            Self.record("StripeContracts4.FinancialConnections.Accounts.Subscribe.route", expected: 4) { Benchmark.consume(StripeContracts4.FinancialConnections.Accounts.Subscribe.route) }
            Self.record("StripeContracts4.FinancialConnections.Accounts.Unsubscribe.route", expected: 4) { Benchmark.consume(StripeContracts4.FinancialConnections.Accounts.Unsubscribe.route) }
            Self.record("StripeContracts4.FinancialConnections.Sessions.Create.route", expected: 3) { Benchmark.consume(StripeContracts4.FinancialConnections.Sessions.Create.route) }
            Self.record("StripeContracts4.FinancialConnections.Sessions.Get.route", expected: 3) { Benchmark.consume(StripeContracts4.FinancialConnections.Sessions.Get.route) }
            Self.record("StripeContracts4.FinancialConnections.Transactions.List.route", expected: 3) { Benchmark.consume(StripeContracts4.FinancialConnections.Transactions.List.route) }
            Self.record("StripeContracts4.FinancialConnections.Transactions.Get.route", expected: 3) { Benchmark.consume(StripeContracts4.FinancialConnections.Transactions.Get.route) }
            Self.record("StripeContracts4.Forwarding.Requests.List.route", expected: 2) { Benchmark.consume(StripeContracts4.Forwarding.Requests.List.route) }
            Self.record("StripeContracts4.Forwarding.Requests.Create.route", expected: 2) { Benchmark.consume(StripeContracts4.Forwarding.Requests.Create.route) }
            Self.record("StripeContracts4.Forwarding.Requests.Get.route", expected: 2) { Benchmark.consume(StripeContracts4.Forwarding.Requests.Get.route) }
            Self.record("StripeContracts4.Identity.VerificationReports.List.route", expected: 3) { Benchmark.consume(StripeContracts4.Identity.VerificationReports.List.route) }
            Self.record("StripeContracts4.Identity.VerificationReports.Get.route", expected: 3) { Benchmark.consume(StripeContracts4.Identity.VerificationReports.Get.route) }
            Self.record("StripeContracts4.Identity.VerificationSessions.List.route", expected: 3) { Benchmark.consume(StripeContracts4.Identity.VerificationSessions.List.route) }
            Self.record("StripeContracts4.Identity.VerificationSessions.Create.route", expected: 3) { Benchmark.consume(StripeContracts4.Identity.VerificationSessions.Create.route) }
            Self.record("StripeContracts4.Identity.VerificationSessions.Get.route", expected: 3) { Benchmark.consume(StripeContracts4.Identity.VerificationSessions.Get.route) }
            Self.record("StripeContracts4.Identity.VerificationSessions.Update.route", expected: 3) { Benchmark.consume(StripeContracts4.Identity.VerificationSessions.Update.route) }
            Self.record("StripeContracts4.Identity.VerificationSessions.Cancel.route", expected: 4) { Benchmark.consume(StripeContracts4.Identity.VerificationSessions.Cancel.route) }
            Self.record("StripeContracts4.Identity.VerificationSessions.Redact.route", expected: 4) { Benchmark.consume(StripeContracts4.Identity.VerificationSessions.Redact.route) }
            Self.record("StripeContracts4.InvoicePayments.List.route", expected: 3) { Benchmark.consume(StripeContracts4.InvoicePayments.List.route) }
            Self.record("StripeContracts4.InvoicePayments.Get.route", expected: 3) { Benchmark.consume(StripeContracts4.InvoicePayments.Get.route) }
            Self.record("StripeContracts4.InvoiceRenderingTemplates.List.route", expected: 3) { Benchmark.consume(StripeContracts4.InvoiceRenderingTemplates.List.route) }
            Self.record("StripeContracts4.InvoiceRenderingTemplates.Get.route", expected: 3) { Benchmark.consume(StripeContracts4.InvoiceRenderingTemplates.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StripeContracts4.InvoiceRenderingTemplates.Archive.route", expected: 4) { Benchmark.consume(StripeContracts4.InvoiceRenderingTemplates.Archive.route) }
            Self.record("StripeContracts4.InvoiceRenderingTemplates.Unarchive.route", expected: 4) { Benchmark.consume(StripeContracts4.InvoiceRenderingTemplates.Unarchive.route) }
            Self.record("StripeContracts4.Invoiceitems.List.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoiceitems.List.route) }
            Self.record("StripeContracts4.Invoiceitems.Create.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoiceitems.Create.route) }
            Self.record("StripeContracts4.Invoiceitems.Get.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoiceitems.Get.route) }
            Self.record("StripeContracts4.Invoiceitems.Update.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoiceitems.Update.route) }
            Self.record("StripeContracts4.Invoiceitems.Delete.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoiceitems.Delete.route) }
            Self.record("StripeContracts4.Invoices.CreatePreview.Create.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoices.CreatePreview.Create.route) }
            Self.record("StripeContracts4.Invoices.Search.List.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoices.Search.List.route) }
            Self.record("StripeContracts4.Invoices.Lines.List.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.Lines.List.route) }
            Self.record("StripeContracts4.Invoices.Lines.Update.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.Lines.Update.route) }
            Self.record("StripeContracts4.Invoices.List.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoices.List.route) }
            Self.record("StripeContracts4.Invoices.Create.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoices.Create.route) }
            Self.record("StripeContracts4.Invoices.Get.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.Get.route) }
            Self.record("StripeContracts4.Invoices.Update.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.Update.route) }
            Self.record("StripeContracts4.Invoices.Delete.route", expected: 2) { Benchmark.consume(StripeContracts4.Invoices.Delete.route) }
            Self.record("StripeContracts4.Invoices.AddLines.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.AddLines.route) }
            Self.record("StripeContracts4.Invoices.AttachPayment.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.AttachPayment.route) }
            Self.record("StripeContracts4.Invoices.Finalize.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.Finalize.route) }
            Self.record("StripeContracts4.Invoices.MarkUncollectible.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.MarkUncollectible.route) }
            Self.record("StripeContracts4.Invoices.Pay.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.Pay.route) }
            Self.record("StripeContracts4.Invoices.RemoveLines.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.RemoveLines.route) }
            Self.record("StripeContracts4.Invoices.Send.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.Send.route) }
            Self.record("StripeContracts4.Invoices.UpdateLines.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.UpdateLines.route) }
            Self.record("StripeContracts4.Invoices.Void.route", expected: 3) { Benchmark.consume(StripeContracts4.Invoices.Void.route) }
        }
    }
#endif
