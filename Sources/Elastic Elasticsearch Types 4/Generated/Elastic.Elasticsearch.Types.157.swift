public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TasksNodeTasks: Hashable, Sendable, JSON.Coded {
        public var tasks: [String: Elastic.Elasticsearch.TasksTaskInfo]
        public var name: String?
        public var transportAddress: String?
        public var host: String?
        public var ip: String?
        public var roles: [String]?
        public var attributes: [String: String]?

        public init(
            tasks: [String: Elastic.Elasticsearch.TasksTaskInfo],
            name: String? = nil,
            transportAddress: String? = nil,
            host: String? = nil,
            ip: String? = nil,
            roles: [String]? = nil,
            attributes: [String: String]? = nil
        ) {
            self.tasks = tasks
            self.name = name
            self.transportAddress = transportAddress
            self.host = host
            self.ip = ip
            self.roles = roles
            self.attributes = attributes
        }
    }
}
