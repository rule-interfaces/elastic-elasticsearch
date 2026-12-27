public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslIntervalsMatch: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var analyzer: String?
        public var maxGaps: Int64?
        public var ordered: Bool?
        public var useField: String?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslIntervalsFilter>?

        public init(
            query: String,
            analyzer: String? = nil,
            maxGaps: Int64? = nil,
            ordered: Bool? = nil,
            useField: String? = nil,
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslIntervalsFilter>? = nil
        ) {
            self.query = query
            self.analyzer = analyzer
            self.maxGaps = maxGaps
            self.ordered = ordered
            self.useField = useField
            self.filter = filter
        }
    }
}
