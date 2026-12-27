import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Payout {
    /// The moments between which a payout reaches the bank, in seconds since 1970: the first included, the last not.
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Arrival: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var gte: Int64?
        public var lt: Int64?

        public init(from start: Int64? = nil, before end: Int64? = nil) {
            self.gte = start
            self.lt = end
        }
    }
}
