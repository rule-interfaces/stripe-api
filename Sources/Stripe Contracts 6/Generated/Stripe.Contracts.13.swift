public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductCatalog: ProductCatalog.Interface, Sendable {
        public protocol Interface {
            var trialOffers: StripeContracts6.ProductCatalog.TrialOffers { get }
        }
    }
}

extension StripeContracts6.ProductCatalog: HTTP.Interface {}
