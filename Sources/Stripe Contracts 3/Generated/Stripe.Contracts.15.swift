public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Climate: Climate.Interface, Sendable {
        public protocol Interface {
            var orders: StripeContracts3.Climate.Orders { get }
            var products: StripeContracts3.Climate.Products { get }
            var suppliers: StripeContracts3.Climate.Suppliers { get }
        }
    }
}

extension StripeContracts3.Climate: HTTP.Interface {}
