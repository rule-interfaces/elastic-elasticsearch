public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts6.Application {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchApplication: SearchApplication.Interface, Sendable {
        public protocol Interface {
            var search: ElasticElasticsearchContracts6.Application.SearchApplication.Search { get }
            func get(name: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchApplicationSearchApplication
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts6.Application.SearchApplication.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts6.Application.SearchApplication.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Application.SearchApplication.Reply.Replace
            func delete(name: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                _ query: ElasticElasticsearchContracts6.Application.SearchApplication.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Application.SearchApplication.Reply.GetQuery
            func renderQuery(name: String, _ request: ElasticElasticsearchContracts6.Application.SearchApplication.Request.RenderQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Application.SearchApplication.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_application/search_application"
        \.name
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_application/search_application"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts6.Application.SearchApplication.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Application.SearchApplication.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_application/search_application"
        \.name
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_application/search_application"
        HTTP.Query.form(ElasticElasticsearchContracts6.Application.SearchApplication.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.RenderQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_application/search_application"
        \.name
        "_render_query"
        HTTP.Body.json(ElasticElasticsearchContracts6.Application.SearchApplication.Request.RenderQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var create: Bool?

        public init(create: Bool? = nil) {
            self.create = create
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var indices: [String]
        public var analyticsCollectionName: String?
        public var template: Elastic.Elasticsearch.SearchApplicationSearchApplicationTemplate?

        public init(indices: [String], analyticsCollectionName: String? = nil, template: Elastic.Elasticsearch.SearchApplicationSearchApplicationTemplate? = nil) {
            self.indices = indices
            self.analyticsCollectionName = analyticsCollectionName
            self.template = template
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var from: Int64?
        public var size: Int64?

        public init(q: String? = nil, from: Int64? = nil, size: Int64? = nil) {
            self.q = q
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenderQuery: Hashable, Sendable, JSON.Coded {
        public var params: [String: JSON]?

        public init(params: [String: JSON]? = nil) {
            self.params = params
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts6.Application.SearchApplication.Reply.Replace.Result

        public init(result: ElasticElasticsearchContracts6.Application.SearchApplication.Reply.Replace.Result) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Elastic.Elasticsearch.SearchApplicationSearchApplication]

        public init(count: Int64, results: [Elastic.Elasticsearch.SearchApplicationSearchApplication]) {
            self.count = count
            self.results = results
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Reply.Replace.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "updated": .updated
            case "deleted": .deleted
            case "not_found": .notFound
            case "noop": .noop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .updated: "updated"
        case .deleted: "deleted"
        case .notFound: "not_found"
        case .noop: "noop"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Reply.Replace {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
