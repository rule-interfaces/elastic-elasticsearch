public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCartesianCentroidAggregate: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var meta: [String: JSON]?
        public var location: Elastic.Elasticsearch.CartesianPoint?

        public init(count: Int64, meta: [String: JSON]? = nil, location: Elastic.Elasticsearch.CartesianPoint? = nil) {
            self.count = count
            self.meta = meta
            self.location = location
        }
    }
}
