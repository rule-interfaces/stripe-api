public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonUsCfpbData: Hashable, Sendable, JSON.Coded {
        public var ethnicityDetails: Stripe.PersonEthnicityDetails?
        public var raceDetails: Stripe.PersonRaceDetails?
        public var selfIdentifiedGender: String?

        public init(ethnicityDetails: Stripe.PersonEthnicityDetails? = nil, raceDetails: Stripe.PersonRaceDetails? = nil, selfIdentifiedGender: String? = nil) {
            self.ethnicityDetails = ethnicityDetails
            self.raceDetails = raceDetails
            self.selfIdentifiedGender = selfIdentifiedGender
        }
    }
}
