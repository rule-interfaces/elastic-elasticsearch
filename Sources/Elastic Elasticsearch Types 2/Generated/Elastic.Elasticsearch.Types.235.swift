public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslIntervalsWildcard: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var analyzer: String?
        public var useField: String?

        public init(pattern: String, analyzer: String? = nil, useField: String? = nil) {
            self.pattern = pattern
            self.analyzer = analyzer
            self.useField = useField
        }
    }
}
