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
public import Stripe_Types_7

extension StripeContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreditBalanceSummary: CreditBalanceSummary.Interface, Sendable {
        public protocol Interface {
            func get(_ query: StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.BillingCreditBalanceSummary
        }
    }
}

extension StripeContracts2.Billing.CreditBalanceSummary: HTTP.Interface {}

extension StripeContracts2.Billing.CreditBalanceSummary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/credit_balance_summary"
        HTTP.Query.form(StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.self)
    }
}

extension StripeContracts2.Billing.CreditBalanceSummary {
    public enum Request {}
}

extension StripeContracts2.Billing.CreditBalanceSummary.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var filter: StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter
        public var customer: String?
        public var customerAccount: String?
        public var expand: [String]?

        public init(filter: StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter, customer: String? = nil, customerAccount: String? = nil, expand: [String]? = nil) {
            self.filter = filter
            self.customer = customer
            self.customerAccount = customerAccount
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter.ApplicabilityScope {
    @Form(keys: .snake)
    public struct Prices: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter {
    @Form(keys: .snake)
    public struct ApplicabilityScope: Hashable, Sendable, Form.Coded {
        public var priceType: String?
        public var prices: [StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter.ApplicabilityScope.Prices]?

        public init(priceType: String? = nil, prices: [StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter.ApplicabilityScope.Prices]? = nil) {
            self.priceType = priceType
            self.prices = prices
        }
    }
}

extension StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case applicabilityScope = "applicability_scope"
        case creditGrant = "credit_grant"
    }
}

extension StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery {
    @Form(keys: .snake)
    public struct Filter: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter.TypeValue
        public var applicabilityScope: StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter.ApplicabilityScope?
        public var creditGrant: String?

        public init(
            type: StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter.TypeValue,
            applicabilityScope: StripeContracts2.Billing.CreditBalanceSummary.Request.GetQuery.Filter.ApplicabilityScope? = nil,
            creditGrant: String? = nil
        ) {
            self.type = type
            self.applicabilityScope = applicabilityScope
            self.creditGrant = creditGrant
        }
    }
}
