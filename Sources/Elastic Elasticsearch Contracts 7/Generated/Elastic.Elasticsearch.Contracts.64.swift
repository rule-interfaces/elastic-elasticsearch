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

extension ElasticElasticsearchContracts7.Sql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Async: ElasticElasticsearchContracts7.Sql.Async.Interface, Sendable {
        public protocol Interface {
            var delete: ElasticElasticsearchContracts7.Sql.Async.Delete { get }
            var status: ElasticElasticsearchContracts7.Sql.Async.Status { get }
            func get(id: String, _ query: ElasticElasticsearchContracts7.Sql.Async.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Async.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Async: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Sql.Async.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_sql/async"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts7.Sql.Async.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Sql.Async {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Sql.Async.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var delimiter: String?
        public var format: String?
        public var keepAlive: String?
        public var waitForCompletionTimeout: String?

        public init(delimiter: String? = nil, format: String? = nil, keepAlive: String? = nil, waitForCompletionTimeout: String? = nil) {
            self.delimiter = delimiter
            self.format = format
            self.keepAlive = keepAlive
            self.waitForCompletionTimeout = waitForCompletionTimeout
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Async {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Sql.Async.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isRunning: Bool
        public var isPartial: Bool
        public var rows: [[JSON]]
        public var columns: [Elastic.Elasticsearch.SqlColumn]?
        public var cursor: String?

        public init(id: String, isRunning: Bool, isPartial: Bool, rows: [[JSON]], columns: [Elastic.Elasticsearch.SqlColumn]? = nil, cursor: String? = nil) {
            self.id = id
            self.isRunning = isRunning
            self.isPartial = isPartial
            self.rows = rows
            self.columns = columns
            self.cursor = cursor
        }
    }
}
