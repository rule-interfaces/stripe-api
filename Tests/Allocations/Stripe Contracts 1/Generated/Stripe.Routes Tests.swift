#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts1.V2.Billing.MeterEventAdjustments.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Billing.MeterEventAdjustments.Create.route) }
            Self.record("StripeContracts1.V2.Billing.MeterEventSession.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Billing.MeterEventSession.Create.route) }
            Self.record("StripeContracts1.V2.Billing.MeterEventStream.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Billing.MeterEventStream.Create.route) }
            Self.record("StripeContracts1.V2.Billing.MeterEvents.Create.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Billing.MeterEvents.Create.route) }
            Self.record("StripeContracts1.V2.Commerce.ProductCatalog.Imports.List.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Commerce.ProductCatalog.Imports.List.route) }
            Self.record("StripeContracts1.V2.Commerce.ProductCatalog.Imports.Create.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Commerce.ProductCatalog.Imports.Create.route) }
            Self.record("StripeContracts1.V2.Commerce.ProductCatalog.Imports.Get.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Commerce.ProductCatalog.Imports.Get.route) }
            Self.record("StripeContracts1.V2.Core.AccountLinks.Create.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Core.AccountLinks.Create.route) }
            Self.record("StripeContracts1.V2.Core.AccountTokens.Create.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Core.AccountTokens.Create.route) }
            Self.record("StripeContracts1.V2.Core.AccountTokens.Get.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Core.AccountTokens.Get.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.PersonTokens.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.PersonTokens.Create.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.PersonTokens.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.PersonTokens.Get.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Persons.List.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Persons.List.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Persons.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Persons.Create.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Persons.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Persons.Get.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Persons.Update.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Persons.Update.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Persons.Delete.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Persons.Delete.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.List.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.List.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Create.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Create.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Get.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Get.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Update.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Update.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Close.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Close.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Reject.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Reject.route) }
            Self.record("StripeContracts1.V2.Core.Accounts.Unreject.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Accounts.Unreject.route) }
            Self.record("StripeContracts1.V2.Core.ClaimableSandboxes.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.ClaimableSandboxes.Create.route) }
            Self.record("StripeContracts1.V2.Core.ClaimableSandboxes.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.ClaimableSandboxes.Get.route) }
            Self.record("StripeContracts1.V2.Core.ClaimableSandboxes.RenewOnboardingLink.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.Core.ClaimableSandboxes.RenewOnboardingLink.route)
            }
            Self.record("StripeContracts1.V2.Core.EventDestinations.List.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.EventDestinations.List.route) }
            Self.record("StripeContracts1.V2.Core.EventDestinations.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.EventDestinations.Create.route) }
            Self.record("StripeContracts1.V2.Core.EventDestinations.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.EventDestinations.Get.route) }
            Self.record("StripeContracts1.V2.Core.EventDestinations.Update.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.EventDestinations.Update.route) }
            Self.record("StripeContracts1.V2.Core.EventDestinations.Delete.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.EventDestinations.Delete.route) }
            Self.record("StripeContracts1.V2.Core.EventDestinations.Disable.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.Core.EventDestinations.Disable.route) }
            Self.record("StripeContracts1.V2.Core.EventDestinations.Enable.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.Core.EventDestinations.Enable.route) }
            Self.record("StripeContracts1.V2.Core.EventDestinations.Ping.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.Core.EventDestinations.Ping.route) }
            Self.record("StripeContracts1.V2.Core.Events.List.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Core.Events.List.route) }
            Self.record("StripeContracts1.V2.Core.Events.Get.route", expected: 2) { Benchmark.consume(StripeContracts1.V2.Core.Events.Get.route) }
            Self.record("StripeContracts1.V2.Core.Vault.GbBankAccounts.List.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Vault.GbBankAccounts.List.route) }
            Self.record("StripeContracts1.V2.Core.Vault.GbBankAccounts.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Vault.GbBankAccounts.Create.route) }
            Self.record("StripeContracts1.V2.Core.Vault.GbBankAccounts.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Vault.GbBankAccounts.Get.route) }
            Self.record("StripeContracts1.V2.Core.Vault.GbBankAccounts.Archive.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.Core.Vault.GbBankAccounts.Archive.route) }
            Self.record("StripeContracts1.V2.Core.Vault.GbBankAccounts.Unarchive.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.Core.Vault.GbBankAccounts.Unarchive.route) }
            Self.record("StripeContracts1.V2.Core.Vault.UsBankAccounts.List.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Vault.UsBankAccounts.List.route) }
            Self.record("StripeContracts1.V2.Core.Vault.UsBankAccounts.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Vault.UsBankAccounts.Create.route) }
            Self.record("StripeContracts1.V2.Core.Vault.UsBankAccounts.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Vault.UsBankAccounts.Get.route) }
            Self.record("StripeContracts1.V2.Core.Vault.UsBankAccounts.Update.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.Core.Vault.UsBankAccounts.Update.route) }
            Self.record("StripeContracts1.V2.Core.Vault.UsBankAccounts.Archive.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.Core.Vault.UsBankAccounts.Archive.route) }
            Self.record("StripeContracts1.V2.Core.Vault.UsBankAccounts.ConfirmMicrodeposits.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.Core.Vault.UsBankAccounts.ConfirmMicrodeposits.route)
            }
            Self.record("StripeContracts1.V2.Core.Vault.UsBankAccounts.SendMicrodeposits.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.Core.Vault.UsBankAccounts.SendMicrodeposits.route)
            }
            Self.record("StripeContracts1.V2.Core.Vault.UsBankAccounts.Unarchive.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.Core.Vault.UsBankAccounts.Unarchive.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StripeContracts1.V2.MoneyManagement.Adjustments.List.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.Adjustments.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.Adjustments.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.Adjustments.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.FinancialAccounts.List.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.FinancialAccounts.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.FinancialAccounts.Get.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.FinancialAccounts.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.FinancialAccounts.Update.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.FinancialAccounts.Update.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.FinancialAddresses.List.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.FinancialAddresses.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.FinancialAddresses.Create.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.FinancialAddresses.Create.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.FinancialAddresses.Get.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.FinancialAddresses.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.InboundTransfers.List.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.InboundTransfers.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.InboundTransfers.Create.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.InboundTransfers.Create.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.InboundTransfers.Get.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.InboundTransfers.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.OutboundPayments.List.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.OutboundPayments.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.OutboundPayments.Create.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.OutboundPayments.Create.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.OutboundPayments.Get.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.OutboundPayments.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.OutboundPayments.Cancel.route", expected: 5) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.OutboundPayments.Cancel.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.List.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Create.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Create.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Get.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Update.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Update.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Cancel.route", expected: 5) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Cancel.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutIntents.List.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutIntents.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutIntents.Create.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutIntents.Create.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutIntents.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutIntents.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutIntents.Update.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutIntents.Update.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutIntents.Cancel.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutIntents.Cancel.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutIntents.Confirm.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutIntents.Confirm.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutIntents.RefreshFxQuote.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutIntents.RefreshFxQuote.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutIntents.RefreshRecipientVerification.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutIntents.RefreshRecipientVerification.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutMethods.List.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutMethods.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutMethods.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutMethods.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutMethods.Archive.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutMethods.Archive.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutMethods.Unarchive.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutMethods.Unarchive.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec.Get.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec.Get.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.ReceivedCredits.List.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.ReceivedCredits.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.ReceivedCredits.Get.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.ReceivedCredits.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.RecipientVerifications.Create.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.RecipientVerifications.Create.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.RecipientVerifications.Get.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.RecipientVerifications.Get.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.RecipientVerifications.Acknowledge.route", expected: 5) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.RecipientVerifications.Acknowledge.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Credit.route", expected: 5) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses.Credit.route)
            }
            Self.record("StripeContracts1.V2.MoneyManagement.TransactionEntries.List.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.TransactionEntries.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.TransactionEntries.Get.route", expected: 4) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.TransactionEntries.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.Transactions.List.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.Transactions.List.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.Transactions.Get.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.Transactions.Get.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.Transactions.Update.route", expected: 3) { Benchmark.consume(StripeContracts1.V2.MoneyManagement.Transactions.Update.route) }
            Self.record("StripeContracts1.V2.MoneyManagement.Transactions.RefreshRegulatoryReceipt.route", expected: 4) {
                Benchmark.consume(StripeContracts1.V2.MoneyManagement.Transactions.RefreshRegulatoryReceipt.route)
            }
        }
    }
#endif
