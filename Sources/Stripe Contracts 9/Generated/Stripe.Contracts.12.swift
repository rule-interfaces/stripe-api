public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts9.TestHelpers.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cards: Cards.Interface, Sendable {
        public protocol Interface {
            var shipping: StripeContracts9.TestHelpers.Issuing.Cards.Shipping { get }
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Cards: HTTP.Interface {}
