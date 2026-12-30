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
public import Stripe_Types_5

extension StripeContracts8.Tax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            var createFromCalculation: StripeContracts8.Tax.Transactions.CreateFromCalculation { get }
            var createReversal: StripeContracts8.Tax.Transactions.CreateReversal { get }
            var lineItems: StripeContracts8.Tax.Transactions.LineItems { get }
            func get(transaction: String, _ query: StripeContracts8.Tax.Transactions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TaxTransaction
        }
    }
}

extension StripeContracts8.Tax.Transactions: HTTP.Interface {}

extension StripeContracts8.Tax.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax/transactions"
        \.transaction
        HTTP.Query.form(StripeContracts8.Tax.Transactions.Request.GetQuery.self)
    }
}

extension StripeContracts8.Tax.Transactions {
    public enum Request {}
}

extension StripeContracts8.Tax.Transactions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}
