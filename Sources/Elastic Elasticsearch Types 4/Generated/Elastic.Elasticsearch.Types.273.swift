public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TasksParentTaskInfo: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var cancellable: Bool
        public var headers: [String: String]
        public var id: Int64
        public var node: String
        public var runningTimeInNanos: Int64
        public var startTimeInMillis: Int64
        public var type: String
        public var cancelled: Bool?
        public var description: String?
        public var runningTime: Elastic.Elasticsearch.Duration?
        public var status: JSON?
        public var parentTaskId: String?
        public var originalTaskId: String?
        public var originalStartTimeInMillis: Int64?
        public var originalStartTime: String?
        public var children: [Elastic.Elasticsearch.TasksTaskInfo]?

        public init(
            action: String,
            cancellable: Bool,
            headers: [String: String],
            id: Int64,
            node: String,
            runningTimeInNanos: Int64,
            startTimeInMillis: Int64,
            type: String,
            cancelled: Bool? = nil,
            description: String? = nil,
            runningTime: Elastic.Elasticsearch.Duration? = nil,
            status: JSON? = nil,
            parentTaskId: String? = nil,
            originalTaskId: String? = nil,
            originalStartTimeInMillis: Int64? = nil,
            originalStartTime: String? = nil,
            children: [Elastic.Elasticsearch.TasksTaskInfo]? = nil
        ) {
            self.action = action
            self.cancellable = cancellable
            self.headers = headers
            self.id = id
            self.node = node
            self.runningTimeInNanos = runningTimeInNanos
            self.startTimeInMillis = startTimeInMillis
            self.type = type
            self.cancelled = cancelled
            self.description = description
            self.runningTime = runningTime
            self.status = status
            self.parentTaskId = parentTaskId
            self.originalTaskId = originalTaskId
            self.originalStartTimeInMillis = originalStartTimeInMillis
            self.originalStartTime = originalStartTime
            self.children = children
        }
    }
}
