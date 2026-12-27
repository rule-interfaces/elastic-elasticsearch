public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGetJobsRollupJobStats: Hashable, Sendable, JSON.Coded {
        public var documentsProcessed: Int64
        public var indexFailures: Int64
        public var indexTimeInMs: Int64
        public var indexTotal: Int64
        public var pagesProcessed: Int64
        public var rollupsIndexed: Int64
        public var searchFailures: Int64
        public var searchTimeInMs: Int64
        public var searchTotal: Int64
        public var triggerCount: Int64
        public var processingTimeInMs: Int64
        public var processingTotal: Int64

        public init(
            documentsProcessed: Int64,
            indexFailures: Int64,
            indexTimeInMs: Int64,
            indexTotal: Int64,
            pagesProcessed: Int64,
            rollupsIndexed: Int64,
            searchFailures: Int64,
            searchTimeInMs: Int64,
            searchTotal: Int64,
            triggerCount: Int64,
            processingTimeInMs: Int64,
            processingTotal: Int64
        ) {
            self.documentsProcessed = documentsProcessed
            self.indexFailures = indexFailures
            self.indexTimeInMs = indexTimeInMs
            self.indexTotal = indexTotal
            self.pagesProcessed = pagesProcessed
            self.rollupsIndexed = rollupsIndexed
            self.searchFailures = searchFailures
            self.searchTimeInMs = searchTimeInMs
            self.searchTotal = searchTotal
            self.triggerCount = triggerCount
            self.processingTimeInMs = processingTimeInMs
            self.processingTotal = processingTotal
        }
    }
}
