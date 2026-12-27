public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskFailure: Hashable, Sendable, JSON.Coded {
        public var taskId: Int64
        public var nodeId: String
        public var status: String
        public var reason: Elastic.Elasticsearch.ErrorCause

        public init(taskId: Int64, nodeId: String, status: String, reason: Elastic.Elasticsearch.ErrorCause) {
            self.taskId = taskId
            self.nodeId = nodeId
            self.status = status
            self.reason = reason
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankContainer: Hashable, Sendable, JSON.Coded {
        public var rrf: Elastic.Elasticsearch.RrfRank?

        public init(rrf: Elastic.Elasticsearch.RrfRank? = nil) {
            self.rrf = rrf
        }
    }
}
