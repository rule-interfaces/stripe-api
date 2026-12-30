public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts9.TestHelpers.Issuing.Cards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shipping: Shipping.Interface, Sendable {
        public protocol Interface {
            var deliver: StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver { get }
            var fail: StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Fail { get }
            var `return`: StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Return { get }
            var ship: StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Ship { get }
            var submit: StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Submit { get }
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Cards.Shipping: HTTP.Interface {}
