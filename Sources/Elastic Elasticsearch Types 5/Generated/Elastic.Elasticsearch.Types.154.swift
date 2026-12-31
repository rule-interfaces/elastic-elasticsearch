public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsIndexStats: Hashable, Sendable, JSON.Coded {
        public var completion: Elastic.Elasticsearch.CompletionStats?
        public var denseVector: Elastic.Elasticsearch.ClusterStatsDenseVectorStats?
        public var docs: Elastic.Elasticsearch.DocStats?
        public var fielddata: Elastic.Elasticsearch.FielddataStats?
        public var flush: Elastic.Elasticsearch.FlushStats?
        public var get: Elastic.Elasticsearch.GetStats?
        public var indexing: Elastic.Elasticsearch.IndexingStats?
        public var indices: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>?
        public var merges: Elastic.Elasticsearch.MergesStats?
        public var queryCache: Elastic.Elasticsearch.QueryCacheStats?
        public var recovery: Elastic.Elasticsearch.RecoveryStats?
        public var refresh: Elastic.Elasticsearch.RefreshStats?
        public var requestCache: Elastic.Elasticsearch.RequestCacheStats?
        public var search: Elastic.Elasticsearch.SearchStats?
        public var segments: Elastic.Elasticsearch.SegmentsStats?
        public var sparseVector: Elastic.Elasticsearch.ClusterStatsSparseVectorStats?
        public var store: Elastic.Elasticsearch.StoreStats?
        public var translog: Elastic.Elasticsearch.TranslogStats?
        public var warmer: Elastic.Elasticsearch.WarmerStats?
        public var bulk: Elastic.Elasticsearch.BulkStats?
        public var shardStats: Elastic.Elasticsearch.IndicesStatsShardsTotalStats?

        @inline(never)
        public init(
            completion: Elastic.Elasticsearch.CompletionStats? = nil,
            denseVector: Elastic.Elasticsearch.ClusterStatsDenseVectorStats? = nil,
            docs: Elastic.Elasticsearch.DocStats? = nil,
            fielddata: Elastic.Elasticsearch.FielddataStats? = nil,
            flush: Elastic.Elasticsearch.FlushStats? = nil,
            get: Elastic.Elasticsearch.GetStats? = nil,
            indexing: Elastic.Elasticsearch.IndexingStats? = nil,
            indices: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>? = nil,
            merges: Elastic.Elasticsearch.MergesStats? = nil,
            queryCache: Elastic.Elasticsearch.QueryCacheStats? = nil,
            recovery: Elastic.Elasticsearch.RecoveryStats? = nil,
            refresh: Elastic.Elasticsearch.RefreshStats? = nil,
            requestCache: Elastic.Elasticsearch.RequestCacheStats? = nil,
            search: Elastic.Elasticsearch.SearchStats? = nil,
            segments: Elastic.Elasticsearch.SegmentsStats? = nil,
            sparseVector: Elastic.Elasticsearch.ClusterStatsSparseVectorStats? = nil,
            store: Elastic.Elasticsearch.StoreStats? = nil,
            translog: Elastic.Elasticsearch.TranslogStats? = nil,
            warmer: Elastic.Elasticsearch.WarmerStats? = nil,
            bulk: Elastic.Elasticsearch.BulkStats? = nil,
            shardStats: Elastic.Elasticsearch.IndicesStatsShardsTotalStats? = nil
        ) {
            self.completion = completion
            self.denseVector = denseVector
            self.docs = docs
            self.fielddata = fielddata
            self.flush = flush
            self.get = get
            self.indexing = indexing
            self.indices = indices
            self.merges = merges
            self.queryCache = queryCache
            self.recovery = recovery
            self.refresh = refresh
            self.requestCache = requestCache
            self.search = search
            self.segments = segments
            self.sparseVector = sparseVector
            self.store = store
            self.translog = translog
            self.warmer = warmer
            self.bulk = bulk
            self.shardStats = shardStats
        }
    }
}
