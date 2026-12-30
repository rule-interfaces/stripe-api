public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signals: Signals.Interface, Sendable {
        public protocol Interface {
            var accountActivities: StripeContracts2.V2.Signals.AccountActivities { get }
            var accountEvaluations: StripeContracts2.V2.Signals.AccountEvaluations { get }
            var accountSignals: StripeContracts2.V2.Signals.AccountSignals { get }
        }
    }
}

extension StripeContracts2.V2.Signals: HTTP.Interface {}
