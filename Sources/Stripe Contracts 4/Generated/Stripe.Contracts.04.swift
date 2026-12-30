public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entitlements: Entitlements.Interface, Sendable {
        public protocol Interface {
            var activeEntitlements: StripeContracts4.Entitlements.ActiveEntitlements { get }
            var features: StripeContracts4.Entitlements.Features { get }
        }
    }
}

extension StripeContracts4.Entitlements: HTTP.Interface {}
