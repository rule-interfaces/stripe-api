public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThreeDSecure: ThreeDSecure.Interface, Sendable {
        public protocol Interface {
            var authentications: StripeContracts9.ThreeDSecure.Authentications { get }
        }
    }
}

extension StripeContracts9.ThreeDSecure: HTTP.Interface {}
