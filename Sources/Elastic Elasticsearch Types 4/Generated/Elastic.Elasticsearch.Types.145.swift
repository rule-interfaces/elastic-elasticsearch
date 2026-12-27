public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchShardProfile: Hashable, Sendable, JSON.Coded {
        public var aggregations: [Elastic.Elasticsearch.SearchAggregationProfile]
        public var cluster: String
        public var id: String
        public var index: String
        public var nodeId: String
        public var searches: [Elastic.Elasticsearch.SearchSearchProfile]
        public var shardId: Int64
        public var dfs: Elastic.Elasticsearch.SearchDfsProfile?
        public var fetch: Elastic.Elasticsearch.SearchFetchProfile?
        public var rescore: [Elastic.Elasticsearch.SearchRescoreProfile]?

        public init(
            aggregations: [Elastic.Elasticsearch.SearchAggregationProfile],
            cluster: String,
            id: String,
            index: String,
            nodeId: String,
            searches: [Elastic.Elasticsearch.SearchSearchProfile],
            shardId: Int64,
            dfs: Elastic.Elasticsearch.SearchDfsProfile? = nil,
            fetch: Elastic.Elasticsearch.SearchFetchProfile? = nil,
            rescore: [Elastic.Elasticsearch.SearchRescoreProfile]? = nil
        ) {
            self.aggregations = aggregations
            self.cluster = cluster
            self.id = id
            self.index = index
            self.nodeId = nodeId
            self.searches = searches
            self.shardId = shardId
            self.dfs = dfs
            self.fetch = fetch
            self.rescore = rescore
        }
    }
}
