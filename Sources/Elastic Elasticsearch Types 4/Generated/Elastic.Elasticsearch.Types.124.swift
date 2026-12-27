public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesCloseCloseIndexResult: Hashable, Sendable, JSON.Coded {
        public var closed: Bool
        public var shards: [String: Elastic.Elasticsearch.IndicesCloseCloseShardResult]?

        public init(closed: Bool, shards: [String: Elastic.Elasticsearch.IndicesCloseCloseShardResult]? = nil) {
            self.closed = closed
            self.shards = shards
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsBucketCorrelationAggregation: Hashable, Sendable, JSON.Coded {
        public var function: Elastic.Elasticsearch.AggregationsBucketCorrelationFunction
        public var bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath?

        public init(function: Elastic.Elasticsearch.AggregationsBucketCorrelationFunction, bucketsPath: Elastic.Elasticsearch.AggregationsBucketsPath? = nil) {
            self.function = function
            self.bucketsPath = bucketsPath
        }
    }
}
