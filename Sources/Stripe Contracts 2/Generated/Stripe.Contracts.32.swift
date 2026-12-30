public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var alerts: StripeContracts2.Billing.Alerts { get }
            var creditBalanceSummary: StripeContracts2.Billing.CreditBalanceSummary { get }
            var creditBalanceTransactions: StripeContracts2.Billing.CreditBalanceTransactions { get }
            var creditGrants: StripeContracts2.Billing.CreditGrants { get }
            var feedbackOptions: StripeContracts2.Billing.FeedbackOptions { get }
            var meterEventAdjustments: StripeContracts2.Billing.MeterEventAdjustments { get }
            var meterEvents: StripeContracts2.Billing.MeterEvents { get }
            var meters: StripeContracts2.Billing.Meters { get }
        }
    }
}

extension StripeContracts2.Billing: HTTP.Interface {}
