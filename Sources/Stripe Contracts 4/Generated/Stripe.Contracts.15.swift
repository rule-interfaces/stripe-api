public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinancialConnections: FinancialConnections.Interface, Sendable {
        public protocol Interface {
            var accounts: StripeContracts4.FinancialConnections.Accounts { get }
            var sessions: StripeContracts4.FinancialConnections.Sessions { get }
            var transactions: StripeContracts4.FinancialConnections.Transactions { get }
        }
    }
}

extension StripeContracts4.FinancialConnections: HTTP.Interface {}
