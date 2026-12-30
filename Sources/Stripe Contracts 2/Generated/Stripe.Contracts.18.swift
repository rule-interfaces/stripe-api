public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var installs: StripeContracts2.Apps.Installs { get }
            var secrets: StripeContracts2.Apps.Secrets { get }
        }
    }
}

extension StripeContracts2.Apps: HTTP.Interface {}
