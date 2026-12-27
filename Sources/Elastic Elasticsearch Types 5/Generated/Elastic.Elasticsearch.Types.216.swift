public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslIntervalsAllOf: Hashable, Sendable, JSON.Coded {
        public var intervals: [Elastic.Elasticsearch.QueryDslIntervalsContainer]
        public var maxGaps: Int64?
        public var ordered: Bool?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslIntervalsFilter>?

        public init(
            intervals: [Elastic.Elasticsearch.QueryDslIntervalsContainer],
            maxGaps: Int64? = nil,
            ordered: Bool? = nil,
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslIntervalsFilter>? = nil
        ) {
            self.intervals = intervals
            self.maxGaps = maxGaps
            self.ordered = ordered
            self.filter = filter
        }
    }
}
