public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Stripe_Contracts_1
public import Stripe_Contracts_2

extension StripeContracts11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var billing: StripeContracts1.V2.Billing { get }
            var commerce: StripeContracts1.V2.Commerce { get }
            var core: StripeContracts1.V2.Core { get }
            var moneyManagement: StripeContracts1.V2.MoneyManagement { get }
            var signals: StripeContracts2.V2.Signals { get }
            var testHelpers: StripeContracts2.V2.TestHelpers { get }
        }
    }
}

extension StripeContracts11.V2: HTTP.Interface {}

extension StripeContracts11.V2 {
    public typealias Billing = StripeContracts1.V2.Billing
}

extension StripeContracts11.V2 {
    public typealias Commerce = StripeContracts1.V2.Commerce
}

extension StripeContracts11.V2 {
    public typealias Core = StripeContracts1.V2.Core
}

extension StripeContracts11.V2 {
    public typealias MoneyManagement = StripeContracts1.V2.MoneyManagement
}

extension StripeContracts11.V2 {
    public typealias Signals = StripeContracts2.V2.Signals
}

extension StripeContracts11.V2 {
    public typealias TestHelpers = StripeContracts2.V2.TestHelpers
}
