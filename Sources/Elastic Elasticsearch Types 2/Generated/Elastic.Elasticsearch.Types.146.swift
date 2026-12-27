public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeoLineAggregate: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var geometry: Elastic.Elasticsearch.GeoLine
        public var properties: JSON
        public var meta: [String: JSON]?

        public init(type: String, geometry: Elastic.Elasticsearch.GeoLine, properties: JSON, meta: [String: JSON]? = nil) {
            self.type = type
            self.geometry = geometry
            self.properties = properties
            self.meta = meta
        }
    }
}
