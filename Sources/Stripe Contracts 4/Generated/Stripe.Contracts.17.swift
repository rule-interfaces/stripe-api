public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forwarding: Forwarding.Interface, Sendable {
        public protocol Interface {
            var requests: StripeContracts4.Forwarding.Requests { get }
        }
    }
}

extension StripeContracts4.Forwarding: HTTP.Interface {}
