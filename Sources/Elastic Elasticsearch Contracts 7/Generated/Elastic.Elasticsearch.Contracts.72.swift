public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts7.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts7.Tasks.Cancel.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TasksTaskListResponseBase
        }
    }
}

extension ElasticElasticsearchContracts7.Tasks.Cancel: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Tasks.Cancel.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_tasks/_cancel"
        HTTP.Query.form(ElasticElasticsearchContracts7.Tasks.Cancel.RequestValues.CallAsFunctionQuery.self).minimum(1, "nodes") { $0.nodes?.count }
    }
}

extension ElasticElasticsearchContracts7.Tasks.Cancel {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Tasks.Cancel.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var actions: ElasticElasticsearchContracts7.Tasks.Cancel.RequestValues.CallAsFunctionQuery.Actions?
        public var nodes: [String]?
        public var parentTaskId: String?
        public var waitForCompletion: Bool?

        public init(
            actions: ElasticElasticsearchContracts7.Tasks.Cancel.RequestValues.CallAsFunctionQuery.Actions? = nil,
            nodes: [String]? = nil,
            parentTaskId: String? = nil,
            waitForCompletion: Bool? = nil
        ) {
            self.actions = actions
            self.nodes = nodes
            self.parentTaskId = parentTaskId
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts7.Tasks.Cancel.RequestValues.CallAsFunctionQuery.Actions {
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

extension ElasticElasticsearchContracts7.Tasks.Cancel.RequestValues.CallAsFunctionQuery {
    public indirect enum Actions: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
