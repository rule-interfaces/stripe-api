public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts8.Tax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Associations: Associations.Interface, Sendable {
        public protocol Interface {
            var find: StripeContracts8.Tax.Associations.Find { get }
        }
    }
}

extension StripeContracts8.Tax.Associations: HTTP.Interface {}
