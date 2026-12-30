public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsBilliePaymentMethodOptionsResourceCompanyDetails: Hashable, Sendable, JSON.Coded {
        public var registeredAddress: Stripe.PaymentFlowsPrivatePaymentMethodsBilliePaymentMethodOptionsResourceCompanyDetailsResourceCompanyDetailsRegisteredAddress?
        public var registeredName: String?
        public var registrationNumber: String?
        public var registrationType: Stripe.PaymentFlowsPrivatePaymentMethodsBilliePaymentMethodOptionsResourceCompanyDetails.RegistrationType?
        public var vat: String?

        public init(
            registeredAddress: Stripe.PaymentFlowsPrivatePaymentMethodsBilliePaymentMethodOptionsResourceCompanyDetailsResourceCompanyDetailsRegisteredAddress? = nil,
            registeredName: String? = nil,
            registrationNumber: String? = nil,
            registrationType: Stripe.PaymentFlowsPrivatePaymentMethodsBilliePaymentMethodOptionsResourceCompanyDetails.RegistrationType? = nil,
            vat: String? = nil
        ) {
            self.registeredAddress = registeredAddress
            self.registeredName = registeredName
            self.registrationNumber = registrationNumber
            self.registrationType = registrationType
            self.vat = vat
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsBilliePaymentMethodOptionsResourceCompanyDetails.RegistrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ch_ein": .chEin
            case "de_hrb": .deHrb
            case "dk_cvr": .dkCvr
            case "es_cif": .esCif
            case "fi_tunnus": .fiTunnus
            case "fr_siren": .frSiren
            case "fr_siret": .frSiret
            case "it_rea": .itRea
            case "nl_kvk": .nlKvk
            case "no_org_number": .noOrgNumber
            case "no_pno": .noPno
            case "se_org_number": .seOrgNumber
            case "se_pno": .sePno
            case "uk_crn": .ukCrn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chEin: "ch_ein"
        case .deHrb: "de_hrb"
        case .dkCvr: "dk_cvr"
        case .esCif: "es_cif"
        case .fiTunnus: "fi_tunnus"
        case .frSiren: "fr_siren"
        case .frSiret: "fr_siret"
        case .itRea: "it_rea"
        case .nlKvk: "nl_kvk"
        case .noOrgNumber: "no_org_number"
        case .noPno: "no_pno"
        case .seOrgNumber: "se_org_number"
        case .sePno: "se_pno"
        case .ukCrn: "uk_crn"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsBilliePaymentMethodOptionsResourceCompanyDetails {
    public enum RegistrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chEin
        case deHrb
        case dkCvr
        case esCif
        case fiTunnus
        case frSiren
        case frSiret
        case itRea
        case nlKvk
        case noOrgNumber
        case noPno
        case seOrgNumber
        case sePno
        case ukCrn
        case other(String)
    }
}
