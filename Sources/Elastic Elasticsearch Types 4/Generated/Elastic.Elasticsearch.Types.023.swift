public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TasksTaskListResponseBase: Hashable, Sendable, JSON.Coded {
        public var nodeFailures: [Elastic.Elasticsearch.ErrorCause]?
        public var taskFailures: [Elastic.Elasticsearch.TaskFailure]?
        public var nodes: [String: Elastic.Elasticsearch.TasksNodeTasks]?
        public var tasks: Elastic.Elasticsearch.TasksTaskInfos?

        public init(
            nodeFailures: [Elastic.Elasticsearch.ErrorCause]? = nil,
            taskFailures: [Elastic.Elasticsearch.TaskFailure]? = nil,
            nodes: [String: Elastic.Elasticsearch.TasksNodeTasks]? = nil,
            tasks: Elastic.Elasticsearch.TasksTaskInfos? = nil
        ) {
            self.nodeFailures = nodeFailures
            self.taskFailures = taskFailures
            self.nodes = nodes
            self.tasks = tasks
        }
    }
}
