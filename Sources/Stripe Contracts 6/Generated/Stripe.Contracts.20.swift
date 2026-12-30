public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Stripe_Types

extension StripeContracts6.Quotes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pdf: Pdf.Interface, Sendable {
        public protocol Interface {
            func get(quote: String, _ query: StripeContracts6.Quotes.Pdf.Request.GetQuery) async throws(Stripe.Failure) -> [Byte]
        }
    }
}

extension StripeContracts6.Quotes.Pdf: HTTP.Interface {}

extension StripeContracts6.Quotes.Pdf.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/quotes"
        \.quote
        "pdf"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/pdf"))
        HTTP.Query.form(StripeContracts6.Quotes.Pdf.Request.GetQuery.self)
        HTTP.Target.Origin("https://files.stripe.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Stripe.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "pdf"), or: Stripe.Failure.refusal)
    }
}

extension StripeContracts6.Quotes.Pdf {
    public enum Request {}
}

extension StripeContracts6.Quotes.Pdf.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}
