public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityCompany: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address?
        public var addressKana: Stripe.LegalEntityJapanAddress?
        public var addressKanji: Stripe.LegalEntityJapanAddress?
        public var administrativeAddress: Stripe.Address?
        public var directorsProvided: Bool?
        public var directorshipDeclaration: Stripe.LegalEntityDirectorshipDeclaration?
        public var executivesProvided: Bool?
        public var exportLicenseId: String?
        public var exportPurposeCode: String?
        public var name: String?
        public var nameKana: String?
        public var nameKanji: String?
        public var ownersProvided: Bool?
        public var ownershipDeclaration: Stripe.LegalEntityUboDeclaration?
        public var ownershipExemptionReason: Stripe.LegalEntityCompany.OwnershipExemptionReason?
        public var phone: String?
        public var physicalAddress: Stripe.Address?
        public var principalPlaceOfBusiness: Stripe.Address?
        public var registrationDate: Stripe.LegalEntityRegistrationDate?
        public var representativeDeclaration: Stripe.LegalEntityRepresentativeDeclaration?
        public var structure: Stripe.LegalEntityCompany.Structure?
        public var taxIdProvided: Bool?
        public var taxIdRegistrar: String?
        public var vatIdProvided: Bool?
        public var verification: Stripe.LegalEntityCompanyVerification?

        @inline(never)
        public init(
            address: Stripe.Address? = nil,
            addressKana: Stripe.LegalEntityJapanAddress? = nil,
            addressKanji: Stripe.LegalEntityJapanAddress? = nil,
            administrativeAddress: Stripe.Address? = nil,
            directorsProvided: Bool? = nil,
            directorshipDeclaration: Stripe.LegalEntityDirectorshipDeclaration? = nil,
            executivesProvided: Bool? = nil,
            exportLicenseId: String? = nil,
            exportPurposeCode: String? = nil,
            name: String? = nil,
            nameKana: String? = nil,
            nameKanji: String? = nil,
            ownersProvided: Bool? = nil,
            ownershipDeclaration: Stripe.LegalEntityUboDeclaration? = nil,
            ownershipExemptionReason: Stripe.LegalEntityCompany.OwnershipExemptionReason? = nil,
            phone: String? = nil,
            physicalAddress: Stripe.Address? = nil,
            principalPlaceOfBusiness: Stripe.Address? = nil,
            registrationDate: Stripe.LegalEntityRegistrationDate? = nil,
            representativeDeclaration: Stripe.LegalEntityRepresentativeDeclaration? = nil,
            structure: Stripe.LegalEntityCompany.Structure? = nil,
            taxIdProvided: Bool? = nil,
            taxIdRegistrar: String? = nil,
            vatIdProvided: Bool? = nil,
            verification: Stripe.LegalEntityCompanyVerification? = nil
        ) {
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.administrativeAddress = administrativeAddress
            self.directorsProvided = directorsProvided
            self.directorshipDeclaration = directorshipDeclaration
            self.executivesProvided = executivesProvided
            self.exportLicenseId = exportLicenseId
            self.exportPurposeCode = exportPurposeCode
            self.name = name
            self.nameKana = nameKana
            self.nameKanji = nameKanji
            self.ownersProvided = ownersProvided
            self.ownershipDeclaration = ownershipDeclaration
            self.ownershipExemptionReason = ownershipExemptionReason
            self.phone = phone
            self.physicalAddress = physicalAddress
            self.principalPlaceOfBusiness = principalPlaceOfBusiness
            self.registrationDate = registrationDate
            self.representativeDeclaration = representativeDeclaration
            self.structure = structure
            self.taxIdProvided = taxIdProvided
            self.taxIdRegistrar = taxIdRegistrar
            self.vatIdProvided = vatIdProvided
            self.verification = verification
        }
    }
}

extension Stripe.LegalEntityCompany.OwnershipExemptionReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "qualified_entity_exceeds_ownership_threshold": .qualifiedEntityExceedsOwnershipThreshold
            case "qualifies_as_financial_institution": .qualifiesAsFinancialInstitution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .qualifiedEntityExceedsOwnershipThreshold: "qualified_entity_exceeds_ownership_threshold"
        case .qualifiesAsFinancialInstitution: "qualifies_as_financial_institution"
        case .other(let value): value
        }
    }
}

extension Stripe.LegalEntityCompany.Structure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free_zone_establishment": .freeZoneEstablishment
            case "free_zone_llc": .freeZoneLlc
            case "government_instrumentality": .governmentInstrumentality
            case "governmental_unit": .governmentalUnit
            case "incorporated_non_profit": .incorporatedNonProfit
            case "incorporated_partnership": .incorporatedPartnership
            case "limited_liability_partnership": .limitedLiabilityPartnership
            case "llc": .llc
            case "multi_member_llc": .multiMemberLlc
            case "private_company": .privateCompany
            case "private_corporation": .privateCorporation
            case "private_partnership": .privatePartnership
            case "public_company": .publicCompany
            case "public_corporation": .publicCorporation
            case "public_partnership": .publicPartnership
            case "registered_charity": .registeredCharity
            case "single_member_llc": .singleMemberLlc
            case "sole_establishment": .soleEstablishment
            case "sole_proprietorship": .soleProprietorship
            case "tax_exempt_government_instrumentality": .taxExemptGovernmentInstrumentality
            case "unincorporated_association": .unincorporatedAssociation
            case "unincorporated_non_profit": .unincorporatedNonProfit
            case "unincorporated_partnership": .unincorporatedPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .freeZoneEstablishment: "free_zone_establishment"
        case .freeZoneLlc: "free_zone_llc"
        case .governmentInstrumentality: "government_instrumentality"
        case .governmentalUnit: "governmental_unit"
        case .incorporatedNonProfit: "incorporated_non_profit"
        case .incorporatedPartnership: "incorporated_partnership"
        case .limitedLiabilityPartnership: "limited_liability_partnership"
        case .llc: "llc"
        case .multiMemberLlc: "multi_member_llc"
        case .privateCompany: "private_company"
        case .privateCorporation: "private_corporation"
        case .privatePartnership: "private_partnership"
        case .publicCompany: "public_company"
        case .publicCorporation: "public_corporation"
        case .publicPartnership: "public_partnership"
        case .registeredCharity: "registered_charity"
        case .singleMemberLlc: "single_member_llc"
        case .soleEstablishment: "sole_establishment"
        case .soleProprietorship: "sole_proprietorship"
        case .taxExemptGovernmentInstrumentality: "tax_exempt_government_instrumentality"
        case .unincorporatedAssociation: "unincorporated_association"
        case .unincorporatedNonProfit: "unincorporated_non_profit"
        case .unincorporatedPartnership: "unincorporated_partnership"
        case .other(let value): value
        }
    }
}

extension Stripe.LegalEntityCompany {
    public enum OwnershipExemptionReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case qualifiedEntityExceedsOwnershipThreshold
        case qualifiesAsFinancialInstitution
        case other(String)
    }
}

extension Stripe.LegalEntityCompany {
    public enum Structure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case freeZoneEstablishment
        case freeZoneLlc
        case governmentInstrumentality
        case governmentalUnit
        case incorporatedNonProfit
        case incorporatedPartnership
        case limitedLiabilityPartnership
        case llc
        case multiMemberLlc
        case privateCompany
        case privateCorporation
        case privatePartnership
        case publicCompany
        case publicCorporation
        case publicPartnership
        case registeredCharity
        case singleMemberLlc
        case soleEstablishment
        case soleProprietorship
        case taxExemptGovernmentInstrumentality
        case unincorporatedAssociation
        case unincorporatedNonProfit
        case unincorporatedPartnership
        case other(String)
    }
}
