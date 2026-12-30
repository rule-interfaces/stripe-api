public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts9.TestHelpers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Terminal: Terminal.Interface, Sendable {
        public protocol Interface {
            var readers: StripeContracts9.TestHelpers.Terminal.Readers { get }
        }
    }
}

extension StripeContracts9.TestHelpers.Terminal: HTTP.Interface {}
