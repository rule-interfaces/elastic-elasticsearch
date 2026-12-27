public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts6.Rollup {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Job: Job.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.GetId
            func replace(id: String, _ request: ElasticElasticsearchContracts6.Rollup.Job.Request.Replace) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.Delete
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.Get
            func start(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.Start
            func stop(
                id: String,
                _ query: ElasticElasticsearchContracts6.Rollup.Job.Request.StopQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Rollup.Job.Reply.Stop
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Rollup.Job.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_rollup/job"
        \.id
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_rollup/job"
        \.id
        HTTP.Body.json(ElasticElasticsearchContracts6.Rollup.Job.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_rollup/job"
        \.id
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_rollup/job"
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_rollup/job"
        \.id
        "_start"
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_rollup/job"
        \.id
        "_stop"
        HTTP.Query.form(ElasticElasticsearchContracts6.Rollup.Job.Request.StopQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Rollup.Job.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var cron: String
        public var groups: Elastic.Elasticsearch.RollupGroupings
        public var indexPattern: String
        public var pageSize: Int64
        public var rollupIndex: String
        public var metrics: [Elastic.Elasticsearch.RollupFieldMetric]?
        public var timeout: Elastic.Elasticsearch.Duration?
        public var headers: [String: ElasticElasticsearchContracts6.Rollup.Job.Request.Replace.Headers]?

        public init(
            cron: String,
            groups: Elastic.Elasticsearch.RollupGroupings,
            indexPattern: String,
            pageSize: Int64,
            rollupIndex: String,
            metrics: [Elastic.Elasticsearch.RollupFieldMetric]? = nil,
            timeout: Elastic.Elasticsearch.Duration? = nil,
            headers: [String: ElasticElasticsearchContracts6.Rollup.Job.Request.Replace.Headers]? = nil
        ) {
            self.cron = cron
            self.groups = groups
            self.indexPattern = indexPattern
            self.pageSize = pageSize
            self.rollupIndex = rollupIndex
            self.metrics = metrics
            self.timeout = timeout
            self.headers = headers
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?
        public var waitForCompletion: Bool?

        public init(timeout: String? = nil, waitForCompletion: Bool? = nil) {
            self.timeout = timeout
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Rollup.Job.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var jobs: [Elastic.Elasticsearch.RollupGetJobsRollupJob]

        public init(jobs: [Elastic.Elasticsearch.RollupGetJobsRollupJob]) {
            self.jobs = jobs
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var taskFailures: [Elastic.Elasticsearch.TaskFailure]?

        public init(acknowledged: Bool, taskFailures: [Elastic.Elasticsearch.TaskFailure]? = nil) {
            self.acknowledged = acknowledged
            self.taskFailures = taskFailures
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var jobs: [Elastic.Elasticsearch.RollupGetJobsRollupJob]

        public init(jobs: [Elastic.Elasticsearch.RollupGetJobsRollupJob]) {
            self.jobs = jobs
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var started: Bool

        public init(started: Bool) {
            self.started = started
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        public var stopped: Bool

        public init(stopped: Bool) {
            self.stopped = stopped
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Request.Replace.Headers {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts6.Rollup.Job.Request.Replace {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
