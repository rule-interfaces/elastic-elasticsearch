public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterIndices: Hashable, Sendable, JSON.Coded {
        public var completion: Elastic.Elasticsearch.CompletionStats
        public var count: Int64
        public var docs: Elastic.Elasticsearch.DocStats
        public var fielddata: Elastic.Elasticsearch.FielddataStats
        public var queryCache: Elastic.Elasticsearch.QueryCacheStats
        public var search: Elastic.Elasticsearch.ClusterStatsSearchUsageStats
        public var segments: Elastic.Elasticsearch.SegmentsStats
        public var shards: Elastic.Elasticsearch.ClusterStatsClusterIndicesShards
        public var store: Elastic.Elasticsearch.StoreStats
        public var denseVector: Elastic.Elasticsearch.ClusterStatsDenseVectorStats
        public var sparseVector: Elastic.Elasticsearch.ClusterStatsSparseVectorStats
        public var analysis: Elastic.Elasticsearch.ClusterStatsCharFilterTypes?
        public var mappings: Elastic.Elasticsearch.ClusterStatsFieldTypesMappings?
        public var versions: [Elastic.Elasticsearch.ClusterStatsIndicesVersions]?

        @inline(never)
        public init(
            completion: Elastic.Elasticsearch.CompletionStats,
            count: Int64,
            docs: Elastic.Elasticsearch.DocStats,
            fielddata: Elastic.Elasticsearch.FielddataStats,
            queryCache: Elastic.Elasticsearch.QueryCacheStats,
            search: Elastic.Elasticsearch.ClusterStatsSearchUsageStats,
            segments: Elastic.Elasticsearch.SegmentsStats,
            shards: Elastic.Elasticsearch.ClusterStatsClusterIndicesShards,
            store: Elastic.Elasticsearch.StoreStats,
            denseVector: Elastic.Elasticsearch.ClusterStatsDenseVectorStats,
            sparseVector: Elastic.Elasticsearch.ClusterStatsSparseVectorStats,
            analysis: Elastic.Elasticsearch.ClusterStatsCharFilterTypes? = nil,
            mappings: Elastic.Elasticsearch.ClusterStatsFieldTypesMappings? = nil,
            versions: [Elastic.Elasticsearch.ClusterStatsIndicesVersions]? = nil
        ) {
            self.completion = completion
            self.count = count
            self.docs = docs
            self.fielddata = fielddata
            self.queryCache = queryCache
            self.search = search
            self.segments = segments
            self.shards = shards
            self.store = store
            self.denseVector = denseVector
            self.sparseVector = sparseVector
            self.analysis = analysis
            self.mappings = mappings
            self.versions = versions
        }
    }
}
