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

extension ElasticElasticsearchContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var cancel: ElasticElasticsearchContracts7.Tasks.Cancel { get }
            func cancelTaskId(
                taskId: String,
                _ query: ElasticElasticsearchContracts7.Tasks.Request.CancelTaskIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TasksTaskListResponseBase
            func get(
                taskId: String,
                _ query: ElasticElasticsearchContracts7.Tasks.Request.GetTaskIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Tasks.Reply.GetTaskId
            func get(_ query: ElasticElasticsearchContracts7.Tasks.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TasksTaskListResponseBase
        }
    }
}

extension ElasticElasticsearchContracts7.Tasks: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Tasks.CancelTaskId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_tasks"
        \.taskId
        "_cancel"
        HTTP.Query.form(ElasticElasticsearchContracts7.Tasks.Request.CancelTaskIdQuery.self).minimum(1, "nodes") { $0.nodes?.count }
    }
}

extension ElasticElasticsearchContracts7.Tasks.GetTaskId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_tasks"
        \.taskId
        HTTP.Query.form(ElasticElasticsearchContracts7.Tasks.Request.GetTaskIdQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Tasks.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_tasks"
        HTTP.Query.form(ElasticElasticsearchContracts7.Tasks.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Tasks {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelTaskIdQuery: Hashable, Sendable, Form.Coded {
        public var actions: ElasticElasticsearchContracts7.Tasks.Request.CancelTaskIdQuery.Actions?
        public var nodes: [String]?
        public var parentTaskId: String?
        public var waitForCompletion: Bool?

        public init(actions: ElasticElasticsearchContracts7.Tasks.Request.CancelTaskIdQuery.Actions? = nil, nodes: [String]? = nil, parentTaskId: String? = nil, waitForCompletion: Bool? = nil) {
            self.actions = actions
            self.nodes = nodes
            self.parentTaskId = parentTaskId
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts7.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTaskIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?
        public var waitForCompletion: Bool?

        public init(timeout: String? = nil, waitForCompletion: Bool? = nil) {
            self.timeout = timeout
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts7.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var actions: ElasticElasticsearchContracts7.Tasks.Request.GetQuery.Actions?
        public var detailed: Bool?
        public var groupBy: ElasticElasticsearchContracts7.Tasks.Request.GetQuery.GroupBy?
        public var nodes: Elastic.Elasticsearch.NodeIdsForm?
        public var parentTaskId: String?
        public var timeout: String?
        public var waitForCompletion: Bool?

        public init(
            actions: ElasticElasticsearchContracts7.Tasks.Request.GetQuery.Actions? = nil,
            detailed: Bool? = nil,
            groupBy: ElasticElasticsearchContracts7.Tasks.Request.GetQuery.GroupBy? = nil,
            nodes: Elastic.Elasticsearch.NodeIdsForm? = nil,
            parentTaskId: String? = nil,
            timeout: String? = nil,
            waitForCompletion: Bool? = nil
        ) {
            self.actions = actions
            self.detailed = detailed
            self.groupBy = groupBy
            self.nodes = nodes
            self.parentTaskId = parentTaskId
            self.timeout = timeout
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts7.Tasks {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTaskId: Hashable, Sendable, JSON.Coded {
        public var completed: Bool
        public var task: Elastic.Elasticsearch.TasksTaskInfo
        public var response: JSON?
        public var error: Elastic.Elasticsearch.ErrorCause?

        public init(completed: Bool, task: Elastic.Elasticsearch.TasksTaskInfo, response: JSON? = nil, error: Elastic.Elasticsearch.ErrorCause? = nil) {
            self.completed = completed
            self.task = task
            self.response = response
            self.error = error
        }
    }
}

extension ElasticElasticsearchContracts7.Tasks.Request.CancelTaskIdQuery.Actions {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Tasks.Request.CancelTaskIdQuery {
    public indirect enum Actions: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts7.Tasks.Request.GetQuery.Actions {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Tasks.Request.GetQuery.GroupBy {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Tasks.Request.GetQuery {
    public indirect enum Actions: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts7.Tasks.Request.GetQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nodes
        case parents
        case none
    }
}
