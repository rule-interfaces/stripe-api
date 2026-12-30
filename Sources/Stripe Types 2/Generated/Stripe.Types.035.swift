public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeMultibanco: Hashable, Sendable, JSON.Coded {
        public var entity: String?
        public var reference: String?
        public var refundAccountHolderAddressCity: String?
        public var refundAccountHolderAddressCountry: String?
        public var refundAccountHolderAddressLine1: String?
        public var refundAccountHolderAddressLine2: String?
        public var refundAccountHolderAddressPostalCode: String?
        public var refundAccountHolderAddressState: String?
        public var refundAccountHolderName: String?
        public var refundIban: String?

        public init(
            entity: String? = nil,
            reference: String? = nil,
            refundAccountHolderAddressCity: String? = nil,
            refundAccountHolderAddressCountry: String? = nil,
            refundAccountHolderAddressLine1: String? = nil,
            refundAccountHolderAddressLine2: String? = nil,
            refundAccountHolderAddressPostalCode: String? = nil,
            refundAccountHolderAddressState: String? = nil,
            refundAccountHolderName: String? = nil,
            refundIban: String? = nil
        ) {
            self.entity = entity
            self.reference = reference
            self.refundAccountHolderAddressCity = refundAccountHolderAddressCity
            self.refundAccountHolderAddressCountry = refundAccountHolderAddressCountry
            self.refundAccountHolderAddressLine1 = refundAccountHolderAddressLine1
            self.refundAccountHolderAddressLine2 = refundAccountHolderAddressLine2
            self.refundAccountHolderAddressPostalCode = refundAccountHolderAddressPostalCode
            self.refundAccountHolderAddressState = refundAccountHolderAddressState
            self.refundAccountHolderName = refundAccountHolderName
            self.refundIban = refundIban
        }
    }
}
