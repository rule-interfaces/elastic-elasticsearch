public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetTransformStatsTransformIndexerStats: Hashable, Sendable, JSON.Coded {
        public var documentsIndexed: Int64
        public var documentsProcessed: Int64
        public var exponentialAvgCheckpointDurationMs: Double
        public var exponentialAvgDocumentsIndexed: Double
        public var exponentialAvgDocumentsProcessed: Double
        public var indexFailures: Int64
        public var indexTimeInMs: Int64
        public var indexTotal: Int64
        public var pagesProcessed: Int64
        public var processingTimeInMs: Int64
        public var processingTotal: Int64
        public var searchFailures: Int64
        public var searchTimeInMs: Int64
        public var searchTotal: Int64
        public var triggerCount: Int64
        public var deleteTimeInMs: Int64?
        public var documentsDeleted: Int64?

        public init(
            documentsIndexed: Int64,
            documentsProcessed: Int64,
            exponentialAvgCheckpointDurationMs: Double,
            exponentialAvgDocumentsIndexed: Double,
            exponentialAvgDocumentsProcessed: Double,
            indexFailures: Int64,
            indexTimeInMs: Int64,
            indexTotal: Int64,
            pagesProcessed: Int64,
            processingTimeInMs: Int64,
            processingTotal: Int64,
            searchFailures: Int64,
            searchTimeInMs: Int64,
            searchTotal: Int64,
            triggerCount: Int64,
            deleteTimeInMs: Int64? = nil,
            documentsDeleted: Int64? = nil
        ) {
            self.documentsIndexed = documentsIndexed
            self.documentsProcessed = documentsProcessed
            self.exponentialAvgCheckpointDurationMs = exponentialAvgCheckpointDurationMs
            self.exponentialAvgDocumentsIndexed = exponentialAvgDocumentsIndexed
            self.exponentialAvgDocumentsProcessed = exponentialAvgDocumentsProcessed
            self.indexFailures = indexFailures
            self.indexTimeInMs = indexTimeInMs
            self.indexTotal = indexTotal
            self.pagesProcessed = pagesProcessed
            self.processingTimeInMs = processingTimeInMs
            self.processingTotal = processingTotal
            self.searchFailures = searchFailures
            self.searchTimeInMs = searchTimeInMs
            self.searchTotal = searchTotal
            self.triggerCount = triggerCount
            self.deleteTimeInMs = deleteTimeInMs
            self.documentsDeleted = documentsDeleted
        }
    }
}
