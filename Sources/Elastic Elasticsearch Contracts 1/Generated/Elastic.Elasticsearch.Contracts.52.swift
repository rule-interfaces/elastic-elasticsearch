public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts1.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PendingTasks: PendingTasks.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts1.Cluster.PendingTasks.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.PendingTasks.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.PendingTasks: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cluster.PendingTasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/pending_tasks"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.PendingTasks.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.PendingTasks {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cluster.PendingTasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var local: Bool?
        public var masterTimeout: String?

        public init(local: Bool? = nil, masterTimeout: String? = nil) {
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.PendingTasks {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Cluster.PendingTasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var tasks: [Elastic.Elasticsearch.ClusterPendingTasksPendingTask]

        public init(tasks: [Elastic.Elasticsearch.ClusterPendingTasksPendingTask]) {
            self.tasks = tasks
        }
    }
}
