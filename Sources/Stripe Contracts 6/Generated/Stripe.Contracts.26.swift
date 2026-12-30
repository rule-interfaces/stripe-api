public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Radar: Radar.Interface, Sendable {
        public protocol Interface {
            var earlyFraudWarnings: StripeContracts6.Radar.EarlyFraudWarnings { get }
            var paymentEvaluations: StripeContracts6.Radar.PaymentEvaluations { get }
            var valueListItems: StripeContracts6.Radar.ValueListItems { get }
            var valueLists: StripeContracts6.Radar.ValueLists { get }
        }
    }
}

extension StripeContracts6.Radar: HTTP.Interface {}
