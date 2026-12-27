public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmDeleteAction: Hashable, Sendable, JSON.Coded {
        public var deleteSearchableSnapshot: Bool?

        public init(deleteSearchableSnapshot: Bool? = nil) {
            self.deleteSearchableSnapshot = deleteSearchableSnapshot
        }
    }
}
