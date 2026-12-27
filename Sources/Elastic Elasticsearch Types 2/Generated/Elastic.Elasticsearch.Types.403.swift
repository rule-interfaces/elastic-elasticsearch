public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetTransformStatsTransformProgress: Hashable, Sendable, JSON.Coded {
        public var docsIndexed: Int64
        public var docsProcessed: Int64
        public var docsRemaining: Int64?
        public var percentComplete: Double?
        public var totalDocs: Int64?

        public init(docsIndexed: Int64, docsProcessed: Int64, docsRemaining: Int64? = nil, percentComplete: Double? = nil, totalDocs: Int64? = nil) {
            self.docsIndexed = docsIndexed
            self.docsProcessed = docsProcessed
            self.docsRemaining = docsRemaining
            self.percentComplete = percentComplete
            self.totalDocs = totalDocs
        }
    }
}
