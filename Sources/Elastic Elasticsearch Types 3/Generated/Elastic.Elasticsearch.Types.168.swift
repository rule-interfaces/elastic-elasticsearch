public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTDigestPercentilesAggregate: Hashable, Sendable, JSON.Coded {
        public var values: Elastic.Elasticsearch.AggregationsPercentiles
        public var meta: [String: JSON]?

        public init(values: Elastic.Elasticsearch.AggregationsPercentiles, meta: [String: JSON]? = nil) {
            self.values = values
            self.meta = meta
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTDigestPercentileRanksAggregate: Hashable, Sendable, JSON.Coded {
        public var values: Elastic.Elasticsearch.AggregationsPercentiles
        public var meta: [String: JSON]?

        public init(values: Elastic.Elasticsearch.AggregationsPercentiles, meta: [String: JSON]? = nil) {
            self.values = values
            self.meta = meta
        }
    }
}
