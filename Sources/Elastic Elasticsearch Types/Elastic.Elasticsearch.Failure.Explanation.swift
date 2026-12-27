import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: JSON?

        public init(error: JSON? = nil) {
            self.error = error
        }
    }
}

extension Elastic.Elasticsearch.Failure.Explanation {
    public init(type: String?, reason: String?) {
        var members: [(String, JSON)] = []
        if let reason { members.append(("reason", .string(reason))) }
        if let type { members.append(("type", .string(type))) }
        self.init(error: .object(members))
    }

    public var type: String? { member("type") }

    public var reason: String? { member("reason") ?? String(error) }

    private func member(_ name: String) -> String? {
        String(error?.object?.first { $0.key == name }?.value)
    }
}
