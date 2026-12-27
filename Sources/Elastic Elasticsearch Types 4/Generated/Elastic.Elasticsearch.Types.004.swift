public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReindexTaskInfo: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var startTimeInMillis: Int64
        public var runningTimeInNanos: Int64
        public var cancelled: Bool
        public var description: String?
        public var startTime: String?
        public var runningTime: Elastic.Elasticsearch.Duration?
        public var status: Elastic.Elasticsearch.ReindexStatus?

        public init(
            id: String,
            startTimeInMillis: Int64,
            runningTimeInNanos: Int64,
            cancelled: Bool,
            description: String? = nil,
            startTime: String? = nil,
            runningTime: Elastic.Elasticsearch.Duration? = nil,
            status: Elastic.Elasticsearch.ReindexStatus? = nil
        ) {
            self.id = id
            self.startTimeInMillis = startTimeInMillis
            self.runningTimeInNanos = runningTimeInNanos
            self.cancelled = cancelled
            self.description = description
            self.startTime = startTime
            self.runningTime = runningTime
            self.status = status
        }
    }
}
