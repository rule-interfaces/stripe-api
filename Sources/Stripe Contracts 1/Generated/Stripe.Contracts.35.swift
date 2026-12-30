public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MoneyManagement: MoneyManagement.Interface, Sendable {
        public protocol Interface {
            var adjustments: StripeContracts1.V2.MoneyManagement.Adjustments { get }
            var financialAccounts: StripeContracts1.V2.MoneyManagement.FinancialAccounts { get }
            var financialAddresses: StripeContracts1.V2.MoneyManagement.FinancialAddresses { get }
            var inboundTransfers: StripeContracts1.V2.MoneyManagement.InboundTransfers { get }
            var outboundPayments: StripeContracts1.V2.MoneyManagement.OutboundPayments { get }
            var outboundSetupIntents: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents { get }
            var payoutIntents: StripeContracts1.V2.MoneyManagement.PayoutIntents { get }
            var payoutMethods: StripeContracts1.V2.MoneyManagement.PayoutMethods { get }
            var payoutMethodsBankAccountSpec: StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec { get }
            var receivedCredits: StripeContracts1.V2.MoneyManagement.ReceivedCredits { get }
            var recipientVerifications: StripeContracts1.V2.MoneyManagement.RecipientVerifications { get }
            var testHelpers: StripeContracts1.V2.MoneyManagement.TestHelpers { get }
            var transactionEntries: StripeContracts1.V2.MoneyManagement.TransactionEntries { get }
            var transactions: StripeContracts1.V2.MoneyManagement.Transactions { get }
        }
    }
}

extension StripeContracts1.V2.MoneyManagement: HTTP.Interface {}
