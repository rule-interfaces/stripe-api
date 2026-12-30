public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts2.V2.TestHelpers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MoneyManagement: MoneyManagement.Interface, Sendable {
        public protocol Interface {
            var recipientVerifications: StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications { get }
        }
    }
}

extension StripeContracts2.V2.TestHelpers.MoneyManagement: HTTP.Interface {}
