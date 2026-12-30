public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentNextActionVerifyWithMicrodeposits: Hashable, Sendable, JSON.Coded {
        public var arrivalDate: Int64
        public var hostedVerificationUrl: String
        public var microdepositType: Stripe.SetupIntentNextActionVerifyWithMicrodeposits.MicrodepositType?

        public init(arrivalDate: Int64, hostedVerificationUrl: String, microdepositType: Stripe.SetupIntentNextActionVerifyWithMicrodeposits.MicrodepositType? = nil) {
            self.arrivalDate = arrivalDate
            self.hostedVerificationUrl = hostedVerificationUrl
            self.microdepositType = microdepositType
        }
    }
}

extension Stripe.SetupIntentNextActionVerifyWithMicrodeposits.MicrodepositType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amounts": .amounts
            case "descriptor_code": .descriptorCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amounts: "amounts"
        case .descriptorCode: "descriptor_code"
        case .other(let value): value
        }
    }
}

extension Stripe.SetupIntentNextActionVerifyWithMicrodeposits {
    public enum MicrodepositType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amounts
        case descriptorCode
        case other(String)
    }
}
