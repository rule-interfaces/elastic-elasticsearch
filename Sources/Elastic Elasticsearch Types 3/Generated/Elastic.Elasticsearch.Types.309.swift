public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexingStats: Hashable, Sendable, JSON.Coded {
        public var indexCurrent: Int64
        public var deleteCurrent: Int64
        public var deleteTimeInMillis: Int64
        public var deleteTotal: Int64
        public var isThrottled: Bool
        public var noopUpdateTotal: Int64
        public var throttleTimeInMillis: Int64
        public var indexTimeInMillis: Int64
        public var indexTotal: Int64
        public var indexFailed: Int64
        public var indexFailedDueToVersionConflict: Int64
        public var deleteTime: Elastic.Elasticsearch.Duration?
        public var throttleTime: Elastic.Elasticsearch.Duration?
        public var indexTime: Elastic.Elasticsearch.Duration?
        public var types: [String: Elastic.Elasticsearch.IndexingStats]?
        public var writeLoad: Double?
        public var recentWriteLoad: Double?
        public var peakWriteLoad: Double?

        public init(
            indexCurrent: Int64,
            deleteCurrent: Int64,
            deleteTimeInMillis: Int64,
            deleteTotal: Int64,
            isThrottled: Bool,
            noopUpdateTotal: Int64,
            throttleTimeInMillis: Int64,
            indexTimeInMillis: Int64,
            indexTotal: Int64,
            indexFailed: Int64,
            indexFailedDueToVersionConflict: Int64,
            deleteTime: Elastic.Elasticsearch.Duration? = nil,
            throttleTime: Elastic.Elasticsearch.Duration? = nil,
            indexTime: Elastic.Elasticsearch.Duration? = nil,
            types: [String: Elastic.Elasticsearch.IndexingStats]? = nil,
            writeLoad: Double? = nil,
            recentWriteLoad: Double? = nil,
            peakWriteLoad: Double? = nil
        ) {
            self.indexCurrent = indexCurrent
            self.deleteCurrent = deleteCurrent
            self.deleteTimeInMillis = deleteTimeInMillis
            self.deleteTotal = deleteTotal
            self.isThrottled = isThrottled
            self.noopUpdateTotal = noopUpdateTotal
            self.throttleTimeInMillis = throttleTimeInMillis
            self.indexTimeInMillis = indexTimeInMillis
            self.indexTotal = indexTotal
            self.indexFailed = indexFailed
            self.indexFailedDueToVersionConflict = indexFailedDueToVersionConflict
            self.deleteTime = deleteTime
            self.throttleTime = throttleTime
            self.indexTime = indexTime
            self.types = types
            self.writeLoad = writeLoad
            self.recentWriteLoad = recentWriteLoad
            self.peakWriteLoad = peakWriteLoad
        }
    }
}
