public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts1.V2.Commerce {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductCatalog: ProductCatalog.Interface, Sendable {
        public protocol Interface {
            var imports: StripeContracts1.V2.Commerce.ProductCatalog.Imports { get }
        }
    }
}

extension StripeContracts1.V2.Commerce.ProductCatalog: HTTP.Interface {}

extension StripeContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commerce: Commerce.Interface, Sendable {
        public protocol Interface {
            var productCatalog: StripeContracts1.V2.Commerce.ProductCatalog { get }
        }
    }
}

extension StripeContracts1.V2.Commerce: HTTP.Interface {}
