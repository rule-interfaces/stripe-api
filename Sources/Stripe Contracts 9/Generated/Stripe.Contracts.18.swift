public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts9.TestHelpers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuing: Issuing.Interface, Sendable {
        public protocol Interface {
            var authorizations: StripeContracts9.TestHelpers.Issuing.Authorizations { get }
            var cards: StripeContracts9.TestHelpers.Issuing.Cards { get }
            var personalizationDesigns: StripeContracts9.TestHelpers.Issuing.PersonalizationDesigns { get }
            var settlements: StripeContracts9.TestHelpers.Issuing.Settlements { get }
            var transactions: StripeContracts9.TestHelpers.Issuing.Transactions { get }
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing: HTTP.Interface {}
