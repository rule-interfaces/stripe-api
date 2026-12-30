#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe_Contracts_9
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("StripeContracts9.TestHelpers.ConfirmationTokens.Create.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.ConfirmationTokens.Create.route) }
            Self.record("StripeContracts9.TestHelpers.Customers.FundCashBalance.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Customers.FundCashBalance.route) }
            Self.record("StripeContracts9.TestHelpers.Issuing.Authorizations.FraudChallenges.Respond.Create.route", expected: 4) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Authorizations.FraudChallenges.Respond.Create.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.Authorizations.Create.route", expected: 2) { Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Authorizations.Create.route) }
            Self.record("StripeContracts9.TestHelpers.Issuing.Authorizations.Capture.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Authorizations.Capture.route) }
            Self.record("StripeContracts9.TestHelpers.Issuing.Authorizations.Expire.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Authorizations.Expire.route) }
            Self.record("StripeContracts9.TestHelpers.Issuing.Authorizations.FinalizeAmount.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Authorizations.FinalizeAmount.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.Authorizations.Increment.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Authorizations.Increment.route) }
            Self.record("StripeContracts9.TestHelpers.Issuing.Authorizations.Reverse.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Authorizations.Reverse.route) }
            Self.record("StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Create.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Create.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Fail.Create.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Fail.Create.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Return.Create.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Return.Create.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Ship.Create.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Ship.Create.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Submit.Create.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Submit.Create.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Activate.route", expected: 4) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Activate.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Deactivate.route", expected: 4) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Deactivate.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Reject.route", expected: 4) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns.Reject.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.Settlements.Create.route", expected: 2) { Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Settlements.Create.route) }
            Self.record("StripeContracts9.TestHelpers.Issuing.Settlements.Complete.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Settlements.Complete.route) }
            Self.record("StripeContracts9.TestHelpers.Issuing.Transactions.CreateForceCapture.Create.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Transactions.CreateForceCapture.Create.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund.Create.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund.Create.route)
            }
            Self.record("StripeContracts9.TestHelpers.Issuing.Transactions.Refund.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Issuing.Transactions.Refund.route) }
            Self.record("StripeContracts9.TestHelpers.Refunds.Expire.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Refunds.Expire.route) }
            Self.record("StripeContracts9.TestHelpers.Terminal.Readers.PresentPaymentMethod.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Terminal.Readers.PresentPaymentMethod.route)
            }
            Self.record("StripeContracts9.TestHelpers.Terminal.Readers.SucceedInputCollection.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Terminal.Readers.SucceedInputCollection.route)
            }
            Self.record("StripeContracts9.TestHelpers.Terminal.Readers.TimeoutInputCollection.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Terminal.Readers.TimeoutInputCollection.route)
            }
            Self.record("StripeContracts9.TestHelpers.TestClocks.List.route", expected: 2) { Benchmark.consume(StripeContracts9.TestHelpers.TestClocks.List.route) }
            Self.record("StripeContracts9.TestHelpers.TestClocks.Create.route", expected: 2) { Benchmark.consume(StripeContracts9.TestHelpers.TestClocks.Create.route) }
            Self.record("StripeContracts9.TestHelpers.TestClocks.Get.route", expected: 2) { Benchmark.consume(StripeContracts9.TestHelpers.TestClocks.Get.route) }
            Self.record("StripeContracts9.TestHelpers.TestClocks.Delete.route", expected: 2) { Benchmark.consume(StripeContracts9.TestHelpers.TestClocks.Delete.route) }
            Self.record("StripeContracts9.TestHelpers.TestClocks.Advance.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.TestClocks.Advance.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.InboundTransfers.Fail.route", expected: 4) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.InboundTransfers.Fail.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.InboundTransfers.Return.route", expected: 4) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.InboundTransfers.Return.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.InboundTransfers.Succeed.route", expected: 4) {
                Benchmark.consume(StripeContracts9.TestHelpers.Treasury.InboundTransfers.Succeed.route)
            }
            Self.record("StripeContracts9.TestHelpers.Treasury.OutboundPayments.Update.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.OutboundPayments.Update.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.OutboundPayments.Fail.route", expected: 4) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.OutboundPayments.Fail.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.OutboundPayments.Post.route", expected: 4) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.OutboundPayments.Post.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.OutboundPayments.Return.route", expected: 4) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.OutboundPayments.Return.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Update.route", expected: 3) {
                Benchmark.consume(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Update.route)
            }
            Self.record("StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Fail.route", expected: 4) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Fail.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Post.route", expected: 4) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Post.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Return.route", expected: 4) {
                Benchmark.consume(StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Return.route)
            }
            Self.record("StripeContracts9.TestHelpers.Treasury.ReceivedCredits.Create.route", expected: 3) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.ReceivedCredits.Create.route) }
            Self.record("StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Create.route", expected: 2) { Benchmark.consume(StripeContracts9.TestHelpers.Treasury.ReceivedDebits.Create.route) }
            Self.record("StripeContracts9.ThreeDSecure.Authentications.List.route", expected: 2) { Benchmark.consume(StripeContracts9.ThreeDSecure.Authentications.List.route) }
            Self.record("StripeContracts9.ThreeDSecure.Authentications.Create.route", expected: 2) { Benchmark.consume(StripeContracts9.ThreeDSecure.Authentications.Create.route) }
            Self.record("StripeContracts9.ThreeDSecure.Authentications.Get.route", expected: 2) { Benchmark.consume(StripeContracts9.ThreeDSecure.Authentications.Get.route) }
            Self.record("StripeContracts9.ThreeDSecure.Authentications.Cancel.route", expected: 3) { Benchmark.consume(StripeContracts9.ThreeDSecure.Authentications.Cancel.route) }
            Self.record("StripeContracts9.ThreeDSecure.Authentications.Submit.route", expected: 3) { Benchmark.consume(StripeContracts9.ThreeDSecure.Authentications.Submit.route) }
            Self.record("StripeContracts9.Tokens.Create.route", expected: 2) { Benchmark.consume(StripeContracts9.Tokens.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("StripeContracts9.Tokens.Get.route", expected: 2) { Benchmark.consume(StripeContracts9.Tokens.Get.route) }
            Self.record("StripeContracts9.Topups.List.route", expected: 2) { Benchmark.consume(StripeContracts9.Topups.List.route) }
            Self.record("StripeContracts9.Topups.Create.route", expected: 2) { Benchmark.consume(StripeContracts9.Topups.Create.route) }
            Self.record("StripeContracts9.Topups.Get.route", expected: 2) { Benchmark.consume(StripeContracts9.Topups.Get.route) }
            Self.record("StripeContracts9.Topups.Update.route", expected: 2) { Benchmark.consume(StripeContracts9.Topups.Update.route) }
            Self.record("StripeContracts9.Topups.Cancel.route", expected: 3) { Benchmark.consume(StripeContracts9.Topups.Cancel.route) }
            Self.record("StripeContracts9.Transfers.Reversals.Get.route", expected: 3) { Benchmark.consume(StripeContracts9.Transfers.Reversals.Get.route) }
            Self.record("StripeContracts9.Transfers.Reversals.Update.route", expected: 3) { Benchmark.consume(StripeContracts9.Transfers.Reversals.Update.route) }
            Self.record("StripeContracts9.Transfers.Reversals.List.route", expected: 3) { Benchmark.consume(StripeContracts9.Transfers.Reversals.List.route) }
            Self.record("StripeContracts9.Transfers.Reversals.Create.route", expected: 3) { Benchmark.consume(StripeContracts9.Transfers.Reversals.Create.route) }
            Self.record("StripeContracts9.Transfers.List.route", expected: 2) { Benchmark.consume(StripeContracts9.Transfers.List.route) }
            Self.record("StripeContracts9.Transfers.Create.route", expected: 2) { Benchmark.consume(StripeContracts9.Transfers.Create.route) }
            Self.record("StripeContracts9.Transfers.Get.route", expected: 2) { Benchmark.consume(StripeContracts9.Transfers.Get.route) }
            Self.record("StripeContracts9.Transfers.Update.route", expected: 2) { Benchmark.consume(StripeContracts9.Transfers.Update.route) }
            Self.record("StripeContracts9.Treasury.CreditReversals.List.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.CreditReversals.List.route) }
            Self.record("StripeContracts9.Treasury.CreditReversals.Create.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.CreditReversals.Create.route) }
            Self.record("StripeContracts9.Treasury.CreditReversals.Get.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.CreditReversals.Get.route) }
            Self.record("StripeContracts9.Treasury.DebitReversals.List.route", expected: 2) { Benchmark.consume(StripeContracts9.Treasury.DebitReversals.List.route) }
            Self.record("StripeContracts9.Treasury.DebitReversals.Create.route", expected: 2) { Benchmark.consume(StripeContracts9.Treasury.DebitReversals.Create.route) }
            Self.record("StripeContracts9.Treasury.DebitReversals.Get.route", expected: 2) { Benchmark.consume(StripeContracts9.Treasury.DebitReversals.Get.route) }
            Self.record("StripeContracts9.Treasury.FinancialAccounts.Features.Get.route", expected: 4) { Benchmark.consume(StripeContracts9.Treasury.FinancialAccounts.Features.Get.route) }
            Self.record("StripeContracts9.Treasury.FinancialAccounts.Features.Update.route", expected: 4) { Benchmark.consume(StripeContracts9.Treasury.FinancialAccounts.Features.Update.route) }
            Self.record("StripeContracts9.Treasury.FinancialAccounts.List.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.FinancialAccounts.List.route) }
            Self.record("StripeContracts9.Treasury.FinancialAccounts.Create.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.FinancialAccounts.Create.route) }
            Self.record("StripeContracts9.Treasury.FinancialAccounts.Get.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.FinancialAccounts.Get.route) }
            Self.record("StripeContracts9.Treasury.FinancialAccounts.Update.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.FinancialAccounts.Update.route) }
            Self.record("StripeContracts9.Treasury.FinancialAccounts.Close.route", expected: 4) { Benchmark.consume(StripeContracts9.Treasury.FinancialAccounts.Close.route) }
            Self.record("StripeContracts9.Treasury.InboundTransfers.List.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.InboundTransfers.List.route) }
            Self.record("StripeContracts9.Treasury.InboundTransfers.Create.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.InboundTransfers.Create.route) }
            Self.record("StripeContracts9.Treasury.InboundTransfers.Cancel.route", expected: 4) { Benchmark.consume(StripeContracts9.Treasury.InboundTransfers.Cancel.route) }
            Self.record("StripeContracts9.Treasury.InboundTransfers.Get.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.InboundTransfers.Get.route) }
            Self.record("StripeContracts9.Treasury.OutboundPayments.List.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.OutboundPayments.List.route) }
            Self.record("StripeContracts9.Treasury.OutboundPayments.Create.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.OutboundPayments.Create.route) }
            Self.record("StripeContracts9.Treasury.OutboundPayments.Get.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.OutboundPayments.Get.route) }
            Self.record("StripeContracts9.Treasury.OutboundPayments.Cancel.route", expected: 4) { Benchmark.consume(StripeContracts9.Treasury.OutboundPayments.Cancel.route) }
            Self.record("StripeContracts9.Treasury.OutboundTransfers.List.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.OutboundTransfers.List.route) }
            Self.record("StripeContracts9.Treasury.OutboundTransfers.Create.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.OutboundTransfers.Create.route) }
            Self.record("StripeContracts9.Treasury.OutboundTransfers.Get.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.OutboundTransfers.Get.route) }
            Self.record("StripeContracts9.Treasury.OutboundTransfers.Cancel.route", expected: 4) { Benchmark.consume(StripeContracts9.Treasury.OutboundTransfers.Cancel.route) }
            Self.record("StripeContracts9.Treasury.ReceivedCredits.List.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.ReceivedCredits.List.route) }
            Self.record("StripeContracts9.Treasury.ReceivedCredits.Get.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.ReceivedCredits.Get.route) }
            Self.record("StripeContracts9.Treasury.ReceivedDebits.List.route", expected: 2) { Benchmark.consume(StripeContracts9.Treasury.ReceivedDebits.List.route) }
            Self.record("StripeContracts9.Treasury.ReceivedDebits.Get.route", expected: 2) { Benchmark.consume(StripeContracts9.Treasury.ReceivedDebits.Get.route) }
            Self.record("StripeContracts9.Treasury.TransactionEntries.List.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.TransactionEntries.List.route) }
            Self.record("StripeContracts9.Treasury.TransactionEntries.Get.route", expected: 3) { Benchmark.consume(StripeContracts9.Treasury.TransactionEntries.Get.route) }
            Self.record("StripeContracts9.Treasury.Transactions.List.route", expected: 2) { Benchmark.consume(StripeContracts9.Treasury.Transactions.List.route) }
            Self.record("StripeContracts9.Treasury.Transactions.Get.route", expected: 2) { Benchmark.consume(StripeContracts9.Treasury.Transactions.Get.route) }
        }
    }
#endif
