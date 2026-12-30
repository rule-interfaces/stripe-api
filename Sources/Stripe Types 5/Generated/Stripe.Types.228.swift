public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityCompanyVerificationDocument: Hashable, Sendable, JSON.Coded {
        public var back: Stripe.Expandable<Stripe.File>?
        public var details: String?
        public var detailsCode: String?
        public var front: Stripe.Expandable<Stripe.File>?

        public init(back: Stripe.Expandable<Stripe.File>? = nil, details: String? = nil, detailsCode: String? = nil, front: Stripe.Expandable<Stripe.File>? = nil) {
            self.back = back
            self.details = details
            self.detailsCode = detailsCode
            self.front = front
        }
    }
}
