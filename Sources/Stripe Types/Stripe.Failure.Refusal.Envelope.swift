import Byte
import JSON
import JSON_Macros
import Stripe_Types_1
import Stripe_Types_7

extension Stripe.Failure.Refusal {
    @Coded(keys: .snake, nulls: .omitted)
    struct Envelope: Hashable, Sendable, JSON.Coded {
        var error: Stripe.ApiErrors
    }
}

extension Stripe.Failure.Refusal.Envelope {
    init(reading content: [Byte]) throws(JSON.Error) {
        do throws(JSON.Error) {
            self = try Self.coder.parse(content.span)
        } catch {
            self = try Self.coder.parse(json: Self.plain(try JSON.parse(content)))
        }
    }

    private static func plain(_ json: JSON) -> JSON {
        guard let members = json["error"].object else { return json }
        return .object([("error", .object(members.filter { $0.value.object == nil }.map { ($0.key, $0.value) }))])
    }
}
