public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestHelpers: TestHelpers.Interface, Sendable {
        public protocol Interface {
            var moneyManagement: StripeContracts2.V2.TestHelpers.MoneyManagement { get }
        }
    }
}

extension StripeContracts2.V2.TestHelpers: HTTP.Interface {}
