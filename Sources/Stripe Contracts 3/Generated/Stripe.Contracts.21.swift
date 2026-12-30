public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts3.CreditNotes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lines: Lines.Interface, Sendable {
        public protocol Interface {
            func list(creditNote: String, _ query: StripeContracts3.CreditNotes.Lines.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.CreditNotes.Lines.Reply.List
        }
    }
}

extension StripeContracts3.CreditNotes.Lines: HTTP.Interface {}

extension StripeContracts3.CreditNotes.Lines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/credit_notes/preview/lines")
        "v1/credit_notes"
        \.creditNote
        "lines"
        HTTP.Query.form(StripeContracts3.CreditNotes.Lines.Request.ListQuery.self)
    }
}

extension StripeContracts3.CreditNotes.Lines {
    public enum Request {}
}

extension StripeContracts3.CreditNotes.Lines.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts3.CreditNotes.Lines {
    public enum Reply {}
}

extension StripeContracts3.CreditNotes.Lines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.CreditNoteLineItem]
        public var hasMore: Bool
        public let object: StripeContracts3.CreditNotes.Lines.Reply.List.Object
        public var url: String

        public init(data: [Stripe.CreditNoteLineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.CreditNoteLineItem], hasMore: Bool, object: StripeContracts3.CreditNotes.Lines.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.CreditNotes.Lines.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Lines.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
