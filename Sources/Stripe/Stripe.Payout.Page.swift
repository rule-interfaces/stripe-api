import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Payout {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var limit: Cardinal?
        public var startingAfter: Stripe.Identifier<Stripe.Payout>?
        public var status: Status?
        public var arrivalDate: Arrival?

        public init(
            limit: Cardinal? = nil,
            startingAfter: Stripe.Identifier<Stripe.Payout>? = nil,
            status: Status? = nil,
            arrivalDate: Arrival? = nil
        ) {
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
            self.arrivalDate = arrivalDate
        }
    }
}
