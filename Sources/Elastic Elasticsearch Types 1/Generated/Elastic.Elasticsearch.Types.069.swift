public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetMigrateReindexStatusStatusInProgress: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var totalDocCount: Int64
        public var reindexedDocCount: Int64

        public init(index: String, totalDocCount: Int64, reindexedDocCount: Int64) {
            self.index = index
            self.totalDocCount = totalDocCount
            self.reindexedDocCount = reindexedDocCount
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetMigrateReindexStatusStatusError: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var message: String

        public init(index: String, message: String) {
            self.index = index
            self.message = message
        }
    }
}
