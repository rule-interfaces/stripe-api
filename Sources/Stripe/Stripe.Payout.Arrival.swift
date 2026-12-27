import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Payout {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Arrival: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var gte: Int64?
        public var lt: Int64?

        public init(gte: Int64? = nil, lt: Int64? = nil) {
            self.gte = gte
            self.lt = lt
        }
    }
}
