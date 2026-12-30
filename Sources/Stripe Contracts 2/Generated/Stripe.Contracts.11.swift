public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplePay: ApplePay.Interface, Sendable {
        public protocol Interface {
            var domains: StripeContracts2.ApplePay.Domains { get }
        }
    }
}

extension StripeContracts2.ApplePay: HTTP.Interface {}
