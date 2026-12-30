public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestHelpers: TestHelpers.Interface, Sendable {
        public protocol Interface {
            var confirmationTokens: StripeContracts9.TestHelpers.ConfirmationTokens { get }
            var customers: StripeContracts9.TestHelpers.Customers { get }
            var issuing: StripeContracts9.TestHelpers.Issuing { get }
            var refunds: StripeContracts9.TestHelpers.Refunds { get }
            var terminal: StripeContracts9.TestHelpers.Terminal { get }
            var testClocks: StripeContracts9.TestHelpers.TestClocks { get }
            var treasury: StripeContracts9.TestHelpers.Treasury { get }
        }
    }
}

extension StripeContracts9.TestHelpers: HTTP.Interface {}
