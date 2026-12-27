public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeoCentroidAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var count: Int64?
        public var location: Elastic.Elasticsearch.GeoLocation?

        public init(
            field: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            count: Int64? = nil,
            location: Elastic.Elasticsearch.GeoLocation? = nil
        ) {
            self.field = field
            self.missing = missing
            self.script = script
            self.count = count
            self.location = location
        }
    }
}
