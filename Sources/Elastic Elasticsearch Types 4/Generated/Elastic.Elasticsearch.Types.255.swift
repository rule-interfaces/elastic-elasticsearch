public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchDfsProfile: Hashable, Sendable, JSON.Coded {
        public var statistics: Elastic.Elasticsearch.SearchDfsStatisticsProfile?
        public var knn: [Elastic.Elasticsearch.SearchDfsKnnProfile]?

        public init(statistics: Elastic.Elasticsearch.SearchDfsStatisticsProfile? = nil, knn: [Elastic.Elasticsearch.SearchDfsKnnProfile]? = nil) {
            self.statistics = statistics
            self.knn = knn
        }
    }
}
