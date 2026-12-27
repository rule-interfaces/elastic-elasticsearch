public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLeftBottomRightGeoBounds: Hashable, Sendable, JSON.Coded {
        public var topLeft: Elastic.Elasticsearch.GeoLocation
        public var bottomRight: Elastic.Elasticsearch.GeoLocation

        public init(topLeft: Elastic.Elasticsearch.GeoLocation, bottomRight: Elastic.Elasticsearch.GeoLocation) {
            self.topLeft = topLeft
            self.bottomRight = bottomRight
        }
    }
}
