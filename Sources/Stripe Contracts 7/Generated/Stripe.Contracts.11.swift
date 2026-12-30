public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sigma: Sigma.Interface, Sendable {
        public protocol Interface {
            var savedQueries: StripeContracts7.Sigma.SavedQueries { get }
            var scheduledQueryRuns: StripeContracts7.Sigma.ScheduledQueryRuns { get }
        }
    }
}

extension StripeContracts7.Sigma: HTTP.Interface {}
