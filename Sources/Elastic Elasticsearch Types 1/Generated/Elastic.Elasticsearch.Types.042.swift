public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatTasksTasksRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var action: String?
        public var taskId: String?
        public var parentTaskId: String?
        public var type: String?
        public var startTime: String?
        public var timestamp: String?
        public var runningTimeNs: String?
        public var runningTime: String?
        public var nodeId: String?
        public var ip: String?
        public var port: String?
        public var node: String?
        public var version: String?
        public var xOpaqueId: String?
        public var description: String?

        public init(
            id: String? = nil,
            action: String? = nil,
            taskId: String? = nil,
            parentTaskId: String? = nil,
            type: String? = nil,
            startTime: String? = nil,
            timestamp: String? = nil,
            runningTimeNs: String? = nil,
            runningTime: String? = nil,
            nodeId: String? = nil,
            ip: String? = nil,
            port: String? = nil,
            node: String? = nil,
            version: String? = nil,
            xOpaqueId: String? = nil,
            description: String? = nil
        ) {
            self.id = id
            self.action = action
            self.taskId = taskId
            self.parentTaskId = parentTaskId
            self.type = type
            self.startTime = startTime
            self.timestamp = timestamp
            self.runningTimeNs = runningTimeNs
            self.runningTime = runningTime
            self.nodeId = nodeId
            self.ip = ip
            self.port = port
            self.node = node
            self.version = version
            self.xOpaqueId = xOpaqueId
            self.description = description
        }
    }
}
