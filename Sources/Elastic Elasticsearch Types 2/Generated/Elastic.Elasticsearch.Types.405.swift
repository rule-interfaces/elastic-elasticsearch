public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionResultConditionResolved: Hashable, Sendable, JSON.Coded {
        public var resolvedValues: [String: JSON]?

        public init(resolvedValues: [String: JSON]? = nil) {
            self.resolvedValues = resolvedValues
        }
    }
}
