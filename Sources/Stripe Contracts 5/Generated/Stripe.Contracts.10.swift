public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuing: Issuing.Interface, Sendable {
        public protocol Interface {
            var authorizations: StripeContracts5.Issuing.Authorizations { get }
            var cardholders: StripeContracts5.Issuing.Cardholders { get }
            var cards: StripeContracts5.Issuing.Cards { get }
            var disputes: StripeContracts5.Issuing.Disputes { get }
            var personalizationDesigns: StripeContracts5.Issuing.PersonalizationDesigns { get }
            var physicalBundles: StripeContracts5.Issuing.PhysicalBundles { get }
            var settlements: StripeContracts5.Issuing.Settlements { get }
            var tokens: StripeContracts5.Issuing.Tokens { get }
            var transactions: StripeContracts5.Issuing.Transactions { get }
        }
    }
}

extension StripeContracts5.Issuing: HTTP.Interface {}
