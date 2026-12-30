public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts1.V2.MoneyManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayoutMethodsBankAccountSpec: PayoutMethodsBankAccountSpec.Interface, Sendable {
        public protocol Interface {
            func get(_ query: StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutMethodsBankAccountSpec
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/payout_methods_bank_account_spec"
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec.Request.GetQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethodsBankAccountSpec.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var countries: [String]?

        public init(countries: [String]? = nil) {
            self.countries = countries
        }
    }
}
