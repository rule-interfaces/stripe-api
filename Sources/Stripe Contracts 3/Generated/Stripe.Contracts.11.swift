public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checkout: Checkout.Interface, Sendable {
        public protocol Interface {
            var sessions: StripeContracts3.Checkout.Sessions { get }
        }
    }
}

extension StripeContracts3.Checkout: HTTP.Interface {}
