public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsVariableWidthHistogramAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var buckets: Int64?
        public var shardSize: Int64?
        public var initialBuffer: Int64?
        public var script: Elastic.Elasticsearch.Script?

        public init(field: String? = nil, buckets: Int64? = nil, shardSize: Int64? = nil, initialBuffer: Int64? = nil, script: Elastic.Elasticsearch.Script? = nil) {
            self.field = field
            self.buckets = buckets
            self.shardSize = shardSize
            self.initialBuffer = initialBuffer
            self.script = script
        }
    }
}
