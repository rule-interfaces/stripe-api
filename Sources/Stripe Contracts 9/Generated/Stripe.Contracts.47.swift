public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Treasury: Treasury.Interface, Sendable {
        public protocol Interface {
            var creditReversals: StripeContracts9.Treasury.CreditReversals { get }
            var debitReversals: StripeContracts9.Treasury.DebitReversals { get }
            var financialAccounts: StripeContracts9.Treasury.FinancialAccounts { get }
            var inboundTransfers: StripeContracts9.Treasury.InboundTransfers { get }
            var outboundPayments: StripeContracts9.Treasury.OutboundPayments { get }
            var outboundTransfers: StripeContracts9.Treasury.OutboundTransfers { get }
            var receivedCredits: StripeContracts9.Treasury.ReceivedCredits { get }
            var receivedDebits: StripeContracts9.Treasury.ReceivedDebits { get }
            var transactionEntries: StripeContracts9.Treasury.TransactionEntries { get }
            var transactions: StripeContracts9.Treasury.Transactions { get }
        }
    }
}

extension StripeContracts9.Treasury: HTTP.Interface {}
