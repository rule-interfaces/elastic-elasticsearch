public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCartesianBoundsAggregate: Hashable, Sendable, JSON.Coded {
        public var meta: [String: JSON]?
        public var bounds: Elastic.Elasticsearch.TopLeftBottomRightGeoBounds?

        public init(meta: [String: JSON]? = nil, bounds: Elastic.Elasticsearch.TopLeftBottomRightGeoBounds? = nil) {
            self.meta = meta
            self.bounds = bounds
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeoBoundsAggregate: Hashable, Sendable, JSON.Coded {
        public var meta: [String: JSON]?
        public var bounds: Elastic.Elasticsearch.GeoBounds?

        public init(meta: [String: JSON]? = nil, bounds: Elastic.Elasticsearch.GeoBounds? = nil) {
            self.meta = meta
            self.bounds = bounds
        }
    }
}
