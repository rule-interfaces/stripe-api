import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Identity {
    public struct Report: Sendable {
        package let contract: StripeContracts.API
        package let report: String
    }
}

extension Stripe.Path.Identity {
    public func report(_ report: String) -> Stripe.Path.Identity.Report { .init(contract: contract, report: report) }
}

extension Stripe.Path.Identity.Report {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IdentityVerificationReport {
        try await self.contract.identity.verificationReports.get(report: self.report, StripeContracts4.Identity.VerificationReports.Request.GetQuery(expand: expand))
    }
}
