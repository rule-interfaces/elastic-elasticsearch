public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopRightBottomLeftGeoBounds: Hashable, Sendable, JSON.Coded {
        public var topRight: Elastic.Elasticsearch.GeoLocation
        public var bottomLeft: Elastic.Elasticsearch.GeoLocation

        public init(topRight: Elastic.Elasticsearch.GeoLocation, bottomLeft: Elastic.Elasticsearch.GeoLocation) {
            self.topRight = topRight
            self.bottomLeft = bottomLeft
        }
    }
}
