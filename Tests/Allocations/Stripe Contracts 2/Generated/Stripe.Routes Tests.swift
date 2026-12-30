#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts2.Account.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.Account.Get.route) }
            Self.record("StripeContracts2.AccountLinks.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.AccountLinks.Create.route) }
            Self.record("StripeContracts2.AccountSessions.Create.route", expected: 3) { Benchmark.consume(StripeContracts2.AccountSessions.Create.route) }
            Self.record("StripeContracts2.Accounts.BankAccounts.Create.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.BankAccounts.Create.route) }
            Self.record("StripeContracts2.Accounts.BankAccounts.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.BankAccounts.Get.route) }
            Self.record("StripeContracts2.Accounts.BankAccounts.Update.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.BankAccounts.Update.route) }
            Self.record("StripeContracts2.Accounts.BankAccounts.Delete.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.BankAccounts.Delete.route) }
            Self.record("StripeContracts2.Accounts.Capabilities.List.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Capabilities.List.route) }
            Self.record("StripeContracts2.Accounts.Capabilities.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Capabilities.Get.route) }
            Self.record("StripeContracts2.Accounts.Capabilities.Update.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Capabilities.Update.route) }
            Self.record("StripeContracts2.Accounts.ExternalAccounts.List.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.ExternalAccounts.List.route) }
            Self.record("StripeContracts2.Accounts.ExternalAccounts.Create.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.ExternalAccounts.Create.route) }
            Self.record("StripeContracts2.Accounts.ExternalAccounts.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.ExternalAccounts.Get.route) }
            Self.record("StripeContracts2.Accounts.ExternalAccounts.Update.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.ExternalAccounts.Update.route) }
            Self.record("StripeContracts2.Accounts.ExternalAccounts.Delete.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.ExternalAccounts.Delete.route) }
            Self.record("StripeContracts2.Accounts.People.List.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.People.List.route) }
            Self.record("StripeContracts2.Accounts.People.Create.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.People.Create.route) }
            Self.record("StripeContracts2.Accounts.People.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.People.Get.route) }
            Self.record("StripeContracts2.Accounts.People.Update.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.People.Update.route) }
            Self.record("StripeContracts2.Accounts.People.Delete.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.People.Delete.route) }
            Self.record("StripeContracts2.Accounts.Persons.List.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Persons.List.route) }
            Self.record("StripeContracts2.Accounts.Persons.Create.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Persons.Create.route) }
            Self.record("StripeContracts2.Accounts.Persons.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Persons.Get.route) }
            Self.record("StripeContracts2.Accounts.Persons.Update.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Persons.Update.route) }
            Self.record("StripeContracts2.Accounts.Persons.Delete.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Persons.Delete.route) }
            Self.record("StripeContracts2.Accounts.List.route", expected: 2) { Benchmark.consume(StripeContracts2.Accounts.List.route) }
            Self.record("StripeContracts2.Accounts.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.Accounts.Create.route) }
            Self.record("StripeContracts2.Accounts.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.Accounts.Get.route) }
            Self.record("StripeContracts2.Accounts.Update.route", expected: 2) { Benchmark.consume(StripeContracts2.Accounts.Update.route) }
            Self.record("StripeContracts2.Accounts.Delete.route", expected: 2) { Benchmark.consume(StripeContracts2.Accounts.Delete.route) }
            Self.record("StripeContracts2.Accounts.LoginLinks.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.LoginLinks.route) }
            Self.record("StripeContracts2.Accounts.Reject.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Reject.route) }
            Self.record("StripeContracts2.Accounts.Unreject.route", expected: 3) { Benchmark.consume(StripeContracts2.Accounts.Unreject.route) }
            Self.record("StripeContracts2.ApplePay.Domains.List.route", expected: 2) { Benchmark.consume(StripeContracts2.ApplePay.Domains.List.route) }
            Self.record("StripeContracts2.ApplePay.Domains.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.ApplePay.Domains.Create.route) }
            Self.record("StripeContracts2.ApplePay.Domains.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.ApplePay.Domains.Get.route) }
            Self.record("StripeContracts2.ApplePay.Domains.Delete.route", expected: 2) { Benchmark.consume(StripeContracts2.ApplePay.Domains.Delete.route) }
            Self.record("StripeContracts2.ApplicationFees.Refunds.Get.route", expected: 4) { Benchmark.consume(StripeContracts2.ApplicationFees.Refunds.Get.route) }
            Self.record("StripeContracts2.ApplicationFees.Refunds.Update.route", expected: 4) { Benchmark.consume(StripeContracts2.ApplicationFees.Refunds.Update.route) }
            Self.record("StripeContracts2.ApplicationFees.Refunds.List.route", expected: 4) { Benchmark.consume(StripeContracts2.ApplicationFees.Refunds.List.route) }
            Self.record("StripeContracts2.ApplicationFees.Refunds.Create.route", expected: 4) { Benchmark.consume(StripeContracts2.ApplicationFees.Refunds.Create.route) }
            Self.record("StripeContracts2.ApplicationFees.List.route", expected: 3) { Benchmark.consume(StripeContracts2.ApplicationFees.List.route) }
            Self.record("StripeContracts2.ApplicationFees.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.ApplicationFees.Get.route) }
            Self.record("StripeContracts2.ApplicationFees.Refund.route", expected: 4) { Benchmark.consume(StripeContracts2.ApplicationFees.Refund.route) }
            Self.record("StripeContracts2.Apps.Installs.List.route", expected: 2) { Benchmark.consume(StripeContracts2.Apps.Installs.List.route) }
            Self.record("StripeContracts2.Apps.Installs.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.Apps.Installs.Create.route) }
            Self.record("StripeContracts2.Apps.Installs.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.Apps.Installs.Get.route) }
            Self.record("StripeContracts2.Apps.Installs.Update.route", expected: 2) { Benchmark.consume(StripeContracts2.Apps.Installs.Update.route) }
            Self.record("StripeContracts2.Apps.Installs.Uninstall.route", expected: 3) { Benchmark.consume(StripeContracts2.Apps.Installs.Uninstall.route) }
            Self.record("StripeContracts2.Apps.Secrets.Delete.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.Apps.Secrets.Delete.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StripeContracts2.Apps.Secrets.Find.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.Apps.Secrets.Find.Get.route) }
            Self.record("StripeContracts2.Apps.Secrets.List.route", expected: 2) { Benchmark.consume(StripeContracts2.Apps.Secrets.List.route) }
            Self.record("StripeContracts2.Apps.Secrets.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.Apps.Secrets.Create.route) }
            Self.record("StripeContracts2.Balance.History.List.route", expected: 2) { Benchmark.consume(StripeContracts2.Balance.History.List.route) }
            Self.record("StripeContracts2.Balance.History.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.Balance.History.Get.route) }
            Self.record("StripeContracts2.Balance.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.Balance.Get.route) }
            Self.record("StripeContracts2.BalanceSettings.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.BalanceSettings.Get.route) }
            Self.record("StripeContracts2.BalanceSettings.Update.route", expected: 3) { Benchmark.consume(StripeContracts2.BalanceSettings.Update.route) }
            Self.record("StripeContracts2.BalanceTransactions.List.route", expected: 3) { Benchmark.consume(StripeContracts2.BalanceTransactions.List.route) }
            Self.record("StripeContracts2.BalanceTransactions.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.BalanceTransactions.Get.route) }
            Self.record("StripeContracts2.Billing.Alerts.List.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.Alerts.List.route) }
            Self.record("StripeContracts2.Billing.Alerts.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.Alerts.Create.route) }
            Self.record("StripeContracts2.Billing.Alerts.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.Alerts.Get.route) }
            Self.record("StripeContracts2.Billing.Alerts.Activate.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.Alerts.Activate.route) }
            Self.record("StripeContracts2.Billing.Alerts.Archive.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.Alerts.Archive.route) }
            Self.record("StripeContracts2.Billing.Alerts.Deactivate.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.Alerts.Deactivate.route) }
            Self.record("StripeContracts2.Billing.CreditBalanceSummary.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.CreditBalanceSummary.Get.route) }
            Self.record("StripeContracts2.Billing.CreditBalanceTransactions.List.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.CreditBalanceTransactions.List.route) }
            Self.record("StripeContracts2.Billing.CreditBalanceTransactions.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.CreditBalanceTransactions.Get.route) }
            Self.record("StripeContracts2.Billing.CreditGrants.List.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.CreditGrants.List.route) }
            Self.record("StripeContracts2.Billing.CreditGrants.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.CreditGrants.Create.route) }
            Self.record("StripeContracts2.Billing.CreditGrants.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.CreditGrants.Get.route) }
            Self.record("StripeContracts2.Billing.CreditGrants.Update.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.CreditGrants.Update.route) }
            Self.record("StripeContracts2.Billing.CreditGrants.Expire.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.CreditGrants.Expire.route) }
            Self.record("StripeContracts2.Billing.CreditGrants.Void.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.CreditGrants.Void.route) }
            Self.record("StripeContracts2.Billing.FeedbackOptions.List.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.FeedbackOptions.List.route) }
            Self.record("StripeContracts2.Billing.FeedbackOptions.Create.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.FeedbackOptions.Create.route) }
            Self.record("StripeContracts2.Billing.FeedbackOptions.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.FeedbackOptions.Get.route) }
            Self.record("StripeContracts2.Billing.FeedbackOptions.Update.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.FeedbackOptions.Update.route) }
            Self.record("StripeContracts2.Billing.FeedbackOptions.Deactivate.route", expected: 4) { Benchmark.consume(StripeContracts2.Billing.FeedbackOptions.Deactivate.route) }
            Self.record("StripeContracts2.Billing.MeterEventAdjustments.Create.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.MeterEventAdjustments.Create.route) }
            Self.record("StripeContracts2.Billing.MeterEvents.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.MeterEvents.Create.route) }
            Self.record("StripeContracts2.Billing.Meters.EventSummaries.List.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.Meters.EventSummaries.List.route) }
            Self.record("StripeContracts2.Billing.Meters.List.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.Meters.List.route) }
            Self.record("StripeContracts2.Billing.Meters.Create.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.Meters.Create.route) }
            Self.record("StripeContracts2.Billing.Meters.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.Meters.Get.route) }
            Self.record("StripeContracts2.Billing.Meters.Update.route", expected: 2) { Benchmark.consume(StripeContracts2.Billing.Meters.Update.route) }
            Self.record("StripeContracts2.Billing.Meters.Deactivate.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.Meters.Deactivate.route) }
            Self.record("StripeContracts2.Billing.Meters.Reactivate.route", expected: 3) { Benchmark.consume(StripeContracts2.Billing.Meters.Reactivate.route) }
            Self.record("StripeContracts2.V2.Signals.AccountActivities.Create.route", expected: 3) { Benchmark.consume(StripeContracts2.V2.Signals.AccountActivities.Create.route) }
            Self.record("StripeContracts2.V2.Signals.AccountActivities.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.V2.Signals.AccountActivities.Get.route) }
            Self.record("StripeContracts2.V2.Signals.AccountActivities.Delete.route", expected: 3) { Benchmark.consume(StripeContracts2.V2.Signals.AccountActivities.Delete.route) }
            Self.record("StripeContracts2.V2.Signals.AccountEvaluations.Create.route", expected: 3) { Benchmark.consume(StripeContracts2.V2.Signals.AccountEvaluations.Create.route) }
            Self.record("StripeContracts2.V2.Signals.AccountEvaluations.Get.route", expected: 3) { Benchmark.consume(StripeContracts2.V2.Signals.AccountEvaluations.Get.route) }
            Self.record("StripeContracts2.V2.Signals.AccountSignals.List.route", expected: 2) { Benchmark.consume(StripeContracts2.V2.Signals.AccountSignals.List.route) }
            Self.record("StripeContracts2.V2.Signals.AccountSignals.Get.route", expected: 2) { Benchmark.consume(StripeContracts2.V2.Signals.AccountSignals.Get.route) }
            Self.record("StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Create.route", expected: 4) {
                Benchmark.consume(StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Create.route)
            }
        }
    }
#endif
