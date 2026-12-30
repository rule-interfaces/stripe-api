public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionKonbiniStores: Hashable, Sendable, JSON.Coded {
        public var familymart: Stripe.PaymentIntentNextActionKonbiniFamilymart?
        public var lawson: Stripe.PaymentIntentNextActionKonbiniLawson?
        public var ministop: Stripe.PaymentIntentNextActionKonbiniMinistop?
        public var seicomart: Stripe.PaymentIntentNextActionKonbiniSeicomart?

        public init(
            familymart: Stripe.PaymentIntentNextActionKonbiniFamilymart? = nil,
            lawson: Stripe.PaymentIntentNextActionKonbiniLawson? = nil,
            ministop: Stripe.PaymentIntentNextActionKonbiniMinistop? = nil,
            seicomart: Stripe.PaymentIntentNextActionKonbiniSeicomart? = nil
        ) {
            self.familymart = familymart
            self.lawson = lawson
            self.ministop = ministop
            self.seicomart = seicomart
        }
    }
}
