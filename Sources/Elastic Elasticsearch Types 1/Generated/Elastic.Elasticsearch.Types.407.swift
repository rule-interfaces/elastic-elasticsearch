public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmWaitForSnapshotAction: Hashable, Sendable, JSON.Coded {
        public var policy: String

        public init(policy: String) {
            self.policy = policy
        }
    }
}
