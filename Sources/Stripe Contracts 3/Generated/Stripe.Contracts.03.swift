public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingPortal: BillingPortal.Interface, Sendable {
        public protocol Interface {
            var configurations: StripeContracts3.BillingPortal.Configurations { get }
            var sessions: StripeContracts3.BillingPortal.Sessions { get }
        }
    }
}

extension StripeContracts3.BillingPortal: HTTP.Interface {}
