public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslIntervalsPrefix: Hashable, Sendable, JSON.Coded {
        public var prefix: String
        public var analyzer: String?
        public var useField: String?

        public init(prefix: String, analyzer: String? = nil, useField: String? = nil) {
            self.prefix = prefix
            self.analyzer = analyzer
            self.useField = useField
        }
    }
}
