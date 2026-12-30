public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts1.V2.MoneyManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestHelpers: TestHelpers.Interface, Sendable {
        public protocol Interface {
            var financialAddresses: StripeContracts1.V2.MoneyManagement.TestHelpers.FinancialAddresses { get }
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.TestHelpers: HTTP.Interface {}
