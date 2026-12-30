public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tax: Tax.Interface, Sendable {
        public protocol Interface {
            var associations: StripeContracts8.Tax.Associations { get }
            var calculations: StripeContracts8.Tax.Calculations { get }
            var locations: StripeContracts8.Tax.Locations { get }
            var registrations: StripeContracts8.Tax.Registrations { get }
            var settings: StripeContracts8.Tax.Settings { get }
            var transactions: StripeContracts8.Tax.Transactions { get }
        }
    }
}

extension StripeContracts8.Tax: HTTP.Interface {}
