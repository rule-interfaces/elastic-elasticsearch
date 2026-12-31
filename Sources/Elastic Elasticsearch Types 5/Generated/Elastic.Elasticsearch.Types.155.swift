public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardStats: Hashable, Sendable, JSON.Coded {
        public var commit: Elastic.Elasticsearch.IndicesStatsShardCommit?
        public var completion: Elastic.Elasticsearch.CompletionStats?
        public var denseVector: Elastic.Elasticsearch.ClusterStatsDenseVectorStats?
        public var docs: Elastic.Elasticsearch.DocStats?
        public var fielddata: Elastic.Elasticsearch.FielddataStats?
        public var flush: Elastic.Elasticsearch.FlushStats?
        public var get: Elastic.Elasticsearch.GetStats?
        public var indexing: Elastic.Elasticsearch.IndexingStats?
        public var mappings: Elastic.Elasticsearch.IndicesStatsMappingStats?
        public var merges: Elastic.Elasticsearch.MergesStats?
        public var shardPath: Elastic.Elasticsearch.IndicesStatsShardPath?
        public var queryCache: Elastic.Elasticsearch.IndicesStatsShardQueryCache?
        public var recovery: Elastic.Elasticsearch.RecoveryStats?
        public var refresh: Elastic.Elasticsearch.RefreshStats?
        public var requestCache: Elastic.Elasticsearch.RequestCacheStats?
        public var retentionLeases: Elastic.Elasticsearch.IndicesStatsShardRetentionLeases?
        public var routing: Elastic.Elasticsearch.IndicesStatsShardRouting?
        public var search: Elastic.Elasticsearch.SearchStats?
        public var segments: Elastic.Elasticsearch.SegmentsStats?
        public var seqNo: Elastic.Elasticsearch.IndicesStatsShardSequenceNumber?
        public var sparseVector: Elastic.Elasticsearch.ClusterStatsSparseVectorStats?
        public var store: Elastic.Elasticsearch.StoreStats?
        public var translog: Elastic.Elasticsearch.TranslogStats?
        public var warmer: Elastic.Elasticsearch.WarmerStats?
        public var bulk: Elastic.Elasticsearch.BulkStats?
        public var shards: [String: JSON]?
        public var shardStats: Elastic.Elasticsearch.IndicesStatsShardsTotalStats?
        public var indices: [String: Elastic.Elasticsearch.IndicesStatsShardStats]?

        @inline(never)
        public init(
            commit: Elastic.Elasticsearch.IndicesStatsShardCommit? = nil,
            completion: Elastic.Elasticsearch.CompletionStats? = nil,
            denseVector: Elastic.Elasticsearch.ClusterStatsDenseVectorStats? = nil,
            docs: Elastic.Elasticsearch.DocStats? = nil,
            fielddata: Elastic.Elasticsearch.FielddataStats? = nil,
            flush: Elastic.Elasticsearch.FlushStats? = nil,
            get: Elastic.Elasticsearch.GetStats? = nil,
            indexing: Elastic.Elasticsearch.IndexingStats? = nil,
            mappings: Elastic.Elasticsearch.IndicesStatsMappingStats? = nil,
            merges: Elastic.Elasticsearch.MergesStats? = nil,
            shardPath: Elastic.Elasticsearch.IndicesStatsShardPath? = nil,
            queryCache: Elastic.Elasticsearch.IndicesStatsShardQueryCache? = nil,
            recovery: Elastic.Elasticsearch.RecoveryStats? = nil,
            refresh: Elastic.Elasticsearch.RefreshStats? = nil,
            requestCache: Elastic.Elasticsearch.RequestCacheStats? = nil,
            retentionLeases: Elastic.Elasticsearch.IndicesStatsShardRetentionLeases? = nil,
            routing: Elastic.Elasticsearch.IndicesStatsShardRouting? = nil,
            search: Elastic.Elasticsearch.SearchStats? = nil,
            segments: Elastic.Elasticsearch.SegmentsStats? = nil,
            seqNo: Elastic.Elasticsearch.IndicesStatsShardSequenceNumber? = nil,
            sparseVector: Elastic.Elasticsearch.ClusterStatsSparseVectorStats? = nil,
            store: Elastic.Elasticsearch.StoreStats? = nil,
            translog: Elastic.Elasticsearch.TranslogStats? = nil,
            warmer: Elastic.Elasticsearch.WarmerStats? = nil,
            bulk: Elastic.Elasticsearch.BulkStats? = nil,
            shards: [String: JSON]? = nil,
            shardStats: Elastic.Elasticsearch.IndicesStatsShardsTotalStats? = nil,
            indices: [String: Elastic.Elasticsearch.IndicesStatsShardStats]? = nil
        ) {
            self.commit = commit
            self.completion = completion
            self.denseVector = denseVector
            self.docs = docs
            self.fielddata = fielddata
            self.flush = flush
            self.get = get
            self.indexing = indexing
            self.mappings = mappings
            self.merges = merges
            self.shardPath = shardPath
            self.queryCache = queryCache
            self.recovery = recovery
            self.refresh = refresh
            self.requestCache = requestCache
            self.retentionLeases = retentionLeases
            self.routing = routing
            self.search = search
            self.segments = segments
            self.seqNo = seqNo
            self.sparseVector = sparseVector
            self.store = store
            self.translog = translog
            self.warmer = warmer
            self.bulk = bulk
            self.shards = shards
            self.shardStats = shardStats
            self.indices = indices
        }
    }
}
