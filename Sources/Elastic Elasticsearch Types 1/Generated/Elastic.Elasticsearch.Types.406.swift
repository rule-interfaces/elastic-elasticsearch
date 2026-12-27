public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmSetPriorityAction: Hashable, Sendable, JSON.Coded {
        public var priority: Int64?

        public init(priority: Int64? = nil) {
            self.priority = priority
        }
    }
}
