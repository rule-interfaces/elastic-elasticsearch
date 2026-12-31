import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsearchMultiSearchItem: Hashable, Sendable, JSON.Coded {
        public var took: Int64
        public var timedOut: Bool
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var hits: Elastic.Elasticsearch.SearchHitsMetadata
        public var status: Int64
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]?
        @Named("_clusters")
        public var clusters: Elastic.Elasticsearch.ClusterStatistics?
        public var fields: [String: JSON]?
        public var maxScore: Double?
        public var numReducePhases: Int64?
        public var profile: Elastic.Elasticsearch.SearchProfile?
        public var pitId: String?
        @Named("_scroll_id")
        public var scrollId: String?
        public var suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]?
        public var terminatedEarly: Bool?

        @inline(never)
        public init(
            took: Int64,
            timedOut: Bool,
            shards: Elastic.Elasticsearch.ShardStatistics,
            hits: Elastic.Elasticsearch.SearchHitsMetadata,
            status: Int64,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]? = nil,
            clusters: Elastic.Elasticsearch.ClusterStatistics? = nil,
            fields: [String: JSON]? = nil,
            maxScore: Double? = nil,
            numReducePhases: Int64? = nil,
            profile: Elastic.Elasticsearch.SearchProfile? = nil,
            pitId: String? = nil,
            scrollId: String? = nil,
            suggest: [String: [Elastic.Elasticsearch.SearchSuggest]]? = nil,
            terminatedEarly: Bool? = nil
        ) {
            self.took = took
            self.timedOut = timedOut
            self.shards = shards
            self.hits = hits
            self.status = status
            self.aggregations = aggregations
            self.clusters = clusters
            self.fields = fields
            self.maxScore = maxScore
            self.numReducePhases = numReducePhases
            self.profile = profile
            self.pitId = pitId
            self.scrollId = scrollId
            self.suggest = suggest
            self.terminatedEarly = terminatedEarly
        }
    }
}
