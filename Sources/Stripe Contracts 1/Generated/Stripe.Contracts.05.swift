public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var meterEventAdjustments: StripeContracts1.V2.Billing.MeterEventAdjustments { get }
            var meterEventSession: StripeContracts1.V2.Billing.MeterEventSession { get }
            var meterEventStream: StripeContracts1.V2.Billing.MeterEventStream { get }
            var meterEvents: StripeContracts1.V2.Billing.MeterEvents { get }
        }
    }
}

extension StripeContracts1.V2.Billing: HTTP.Interface {}
