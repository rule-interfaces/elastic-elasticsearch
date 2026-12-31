public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reindex: Reindex.Interface, Sendable {
        public protocol Interface {
            func cancel(
                taskId: String,
                _ query: ElasticElasticsearchContracts1.Reindex.RequestValues.CancelQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.Cancel
            func get(
                taskId: String,
                _ query: ElasticElasticsearchContracts1.Reindex.RequestValues.GetTaskIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.GetTaskId
            func get(_ query: ElasticElasticsearchContracts1.Reindex.RequestValues.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.CallAsFunction
            func rethrottle(
                taskId: String,
                _ query: ElasticElasticsearchContracts1.Reindex.RequestValues.RethrottleQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.Rethrottle
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Reindex.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_reindex"
        \.taskId
        "_cancel"
        HTTP.Query.form(ElasticElasticsearchContracts1.Reindex.RequestValues.CancelQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Reindex.GetTaskId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_reindex"
        \.taskId
        HTTP.Query.form(ElasticElasticsearchContracts1.Reindex.RequestValues.GetTaskIdQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Reindex.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_reindex"
        HTTP.Query.form(ElasticElasticsearchContracts1.Reindex.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Reindex.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_reindex"
        HTTP.Query.form(ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts1.Reindex.Rethrottle: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_reindex"
        \.taskId
        "_rethrottle"
        HTTP.Query.form(ElasticElasticsearchContracts1.Reindex.RequestValues.RethrottleQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Reindex {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var waitForCompletion: Bool?

        public init(waitForCompletion: Bool? = nil) {
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTaskIdQuery: Hashable, Sendable, Form.Coded {
        public var waitForCompletion: Bool?
        public var timeout: String?

        public init(waitForCompletion: Bool? = nil, timeout: String? = nil) {
            self.waitForCompletion = waitForCompletion
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var detailed: Bool?

        public init(detailed: Bool? = nil) {
            self.detailed = detailed
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var refresh: Bool?
        public var requestsPerSecond: Double?
        public var scroll: String?
        public var slices: Elastic.Elasticsearch.TypesSlicesForm?
        public var maxDocs: Int64?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var waitForCompletion: Bool?
        public var requireAlias: Bool?

        public init(
            refresh: Bool? = nil,
            requestsPerSecond: Double? = nil,
            scroll: String? = nil,
            slices: Elastic.Elasticsearch.TypesSlicesForm? = nil,
            maxDocs: Int64? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            waitForCompletion: Bool? = nil,
            requireAlias: Bool? = nil
        ) {
            self.refresh = refresh
            self.requestsPerSecond = requestsPerSecond
            self.scroll = scroll
            self.slices = slices
            self.maxDocs = maxDocs
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.waitForCompletion = waitForCompletion
            self.requireAlias = requireAlias
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var dest: Elastic.Elasticsearch.ReindexDestination
        public var source: Elastic.Elasticsearch.ReindexSource
        public var conflicts: ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunction.Conflicts?
        public var maxDocs: Int64?
        public var script: Elastic.Elasticsearch.Script?

        public init(
            dest: Elastic.Elasticsearch.ReindexDestination,
            source: Elastic.Elasticsearch.ReindexSource,
            conflicts: ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunction.Conflicts? = nil,
            maxDocs: Int64? = nil,
            script: Elastic.Elasticsearch.Script? = nil
        ) {
            self.dest = dest
            self.source = source
            self.conflicts = conflicts
            self.maxDocs = maxDocs
            self.script = script
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct RethrottleQuery: Hashable, Sendable, Form.Coded {
        public var requestsPerSecond: Double
        public var groupBy: ElasticElasticsearchContracts1.Reindex.RequestValues.RethrottleQuery.GroupBy?

        public init(requestsPerSecond: Double, groupBy: ElasticElasticsearchContracts1.Reindex.RequestValues.RethrottleQuery.GroupBy? = nil) {
            self.requestsPerSecond = requestsPerSecond
            self.groupBy = groupBy
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Reindex.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool?
        public var completed: Bool?
        public var id: String?
        public var description: String?
        public var startTimeInMillis: Int64?
        public var startTime: String?
        public var runningTime: Elastic.Elasticsearch.Duration?
        public var runningTimeInNanos: Int64?
        public var cancelled: Bool?
        public var status: Elastic.Elasticsearch.ReindexStatus?
        public var error: Elastic.Elasticsearch.ErrorCause?
        public var response: Elastic.Elasticsearch.ReindexTaskResult?

        public init(
            acknowledged: Bool? = nil,
            completed: Bool? = nil,
            id: String? = nil,
            description: String? = nil,
            startTimeInMillis: Int64? = nil,
            startTime: String? = nil,
            runningTime: Elastic.Elasticsearch.Duration? = nil,
            runningTimeInNanos: Int64? = nil,
            cancelled: Bool? = nil,
            status: Elastic.Elasticsearch.ReindexStatus? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil,
            response: Elastic.Elasticsearch.ReindexTaskResult? = nil
        ) {
            self.acknowledged = acknowledged
            self.completed = completed
            self.id = id
            self.description = description
            self.startTimeInMillis = startTimeInMillis
            self.startTime = startTime
            self.runningTime = runningTime
            self.runningTimeInNanos = runningTimeInNanos
            self.cancelled = cancelled
            self.status = status
            self.error = error
            self.response = response
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTaskId: Hashable, Sendable, JSON.Coded {
        public var completed: Bool
        public var id: String
        public var startTimeInMillis: Int64
        public var runningTimeInNanos: Int64
        public var cancelled: Bool
        public var description: String?
        public var startTime: String?
        public var runningTime: Elastic.Elasticsearch.Duration?
        public var status: Elastic.Elasticsearch.ReindexStatus?
        public var error: Elastic.Elasticsearch.ErrorCause?
        public var response: Elastic.Elasticsearch.ReindexTaskResult?

        public init(
            completed: Bool,
            id: String,
            startTimeInMillis: Int64,
            runningTimeInNanos: Int64,
            cancelled: Bool,
            description: String? = nil,
            startTime: String? = nil,
            runningTime: Elastic.Elasticsearch.Duration? = nil,
            status: Elastic.Elasticsearch.ReindexStatus? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil,
            response: Elastic.Elasticsearch.ReindexTaskResult? = nil
        ) {
            self.completed = completed
            self.id = id
            self.startTimeInMillis = startTimeInMillis
            self.runningTimeInNanos = runningTimeInNanos
            self.cancelled = cancelled
            self.description = description
            self.startTime = startTime
            self.runningTime = runningTime
            self.status = status
            self.error = error
            self.response = response
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var reindex: [Elastic.Elasticsearch.ReindexTaskInfo]
        public var taskFailures: [Elastic.Elasticsearch.TaskFailure]?
        public var nodeFailures: [Elastic.Elasticsearch.ErrorCause]?

        public init(reindex: [Elastic.Elasticsearch.ReindexTaskInfo], taskFailures: [Elastic.Elasticsearch.TaskFailure]? = nil, nodeFailures: [Elastic.Elasticsearch.ErrorCause]? = nil) {
            self.reindex = reindex
            self.taskFailures = taskFailures
            self.nodeFailures = nodeFailures
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var batches: Int64?
        public var created: Int64?
        public var deleted: Int64?
        public var failures: [Elastic.Elasticsearch.BulkByPaginatedSearchFailure]?
        public var noops: Int64?
        public var retries: Elastic.Elasticsearch.Retries?
        public var requestsPerSecond: Double?
        public var sliceId: Int64?
        public var slices: [Elastic.Elasticsearch.ReindexStatus]?
        public var task: String?
        public var throttledMillis: Int64?
        public var throttledUntilMillis: Int64?
        public var timedOut: Bool?
        public var took: Int64?
        public var total: Int64?
        public var updated: Int64?
        public var versionConflicts: Int64?

        public init(
            batches: Int64? = nil,
            created: Int64? = nil,
            deleted: Int64? = nil,
            failures: [Elastic.Elasticsearch.BulkByPaginatedSearchFailure]? = nil,
            noops: Int64? = nil,
            retries: Elastic.Elasticsearch.Retries? = nil,
            requestsPerSecond: Double? = nil,
            sliceId: Int64? = nil,
            slices: [Elastic.Elasticsearch.ReindexStatus]? = nil,
            task: String? = nil,
            throttledMillis: Int64? = nil,
            throttledUntilMillis: Int64? = nil,
            timedOut: Bool? = nil,
            took: Int64? = nil,
            total: Int64? = nil,
            updated: Int64? = nil,
            versionConflicts: Int64? = nil
        ) {
            self.batches = batches
            self.created = created
            self.deleted = deleted
            self.failures = failures
            self.noops = noops
            self.retries = retries
            self.requestsPerSecond = requestsPerSecond
            self.sliceId = sliceId
            self.slices = slices
            self.task = task
            self.throttledMillis = throttledMillis
            self.throttledUntilMillis = throttledUntilMillis
            self.timedOut = timedOut
            self.took = took
            self.total = total
            self.updated = updated
            self.versionConflicts = versionConflicts
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rethrottle: Hashable, Sendable, JSON.Coded {
        public var nodeFailures: [Elastic.Elasticsearch.ErrorCause]?
        public var taskFailures: [Elastic.Elasticsearch.TaskFailure]?
        public var nodes: [String: Elastic.Elasticsearch.ReindexRethrottleReindexNode]?
        public var tasks: Elastic.Elasticsearch.ReindexRethrottleReindexTasks?

        public init(
            nodeFailures: [Elastic.Elasticsearch.ErrorCause]? = nil,
            taskFailures: [Elastic.Elasticsearch.TaskFailure]? = nil,
            nodes: [String: Elastic.Elasticsearch.ReindexRethrottleReindexNode]? = nil,
            tasks: Elastic.Elasticsearch.ReindexRethrottleReindexTasks? = nil
        ) {
            self.nodeFailures = nodeFailures
            self.taskFailures = taskFailures
            self.nodes = nodes
            self.tasks = tasks
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunction.Conflicts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abort": .abort
            case "proceed": .proceed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abort: "abort"
        case .proceed: "proceed"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunction {
    public enum Conflicts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abort
        case proceed
        case other(String)
    }
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues.RethrottleQuery.GroupBy {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Reindex.RequestValues.RethrottleQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nodes
        case parents
        case none
    }
}
