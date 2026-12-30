import Stripe
import Testing

@Suite
struct `Stripe.Version Tests` {
    @Test
    func `the version every request states is the one the description is of`() throws {
        let description = try `Stripe.Samples Tests`.fixture("openapi.json")
        #expect(String(description["info"]["version"] as JSON?) == Stripe.Version.described.description)
    }
}
