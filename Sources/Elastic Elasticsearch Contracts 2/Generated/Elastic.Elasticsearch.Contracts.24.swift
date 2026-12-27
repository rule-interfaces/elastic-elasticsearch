public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connector: Connector.Interface, Sendable {
        public protocol Interface {
            var checkIn: ElasticElasticsearchContracts2.Connector.CheckIn { get }
            var syncJob: ElasticElasticsearchContracts2.Connector.SyncJob { get }
            var filtering: ElasticElasticsearchContracts2.Connector.Filtering { get }
            var apiKeyId: ElasticElasticsearchContracts2.Connector.ApiKeyId { get }
            var configuration: ElasticElasticsearchContracts2.Connector.Configuration { get }
            var error: ElasticElasticsearchContracts2.Connector.Error { get }
            var features: ElasticElasticsearchContracts2.Connector.Features { get }
            var indexName: ElasticElasticsearchContracts2.Connector.IndexName { get }
            var name: ElasticElasticsearchContracts2.Connector.Name { get }
            var native: ElasticElasticsearchContracts2.Connector.Native { get }
            var pipeline: ElasticElasticsearchContracts2.Connector.Pipeline { get }
            var scheduling: ElasticElasticsearchContracts2.Connector.Scheduling { get }
            var serviceType: ElasticElasticsearchContracts2.Connector.ServiceType { get }
            var status: ElasticElasticsearchContracts2.Connector.Status { get }
            func get(connectorId: String, _ query: ElasticElasticsearchContracts2.Connector.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ConnectorConnector
            func replace(
                connectorId: String,
                _ request: ElasticElasticsearchContracts2.Connector.Request.ReplaceConnectorId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Reply.ReplaceConnectorId
            func delete(
                connectorId: String,
                _ query: ElasticElasticsearchContracts2.Connector.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func list(_ query: ElasticElasticsearchContracts2.Connector.Request.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Reply.List
            func create(_ request: ElasticElasticsearchContracts2.Connector.Request.Create) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Reply.Create
            func replace(
                _ request: ElasticElasticsearchContracts2.Connector.Request.ReplaceRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Reply.ReplaceRequest
        }
    }
}

extension ElasticElasticsearchContracts2.Connector: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_connector/_sync_job")
        "_connector"
        \.connectorId
        HTTP.Query.form(ElasticElasticsearchContracts2.Connector.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.ReplaceConnectorId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector"
        \.connectorId
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.Request.ReplaceConnectorId.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_connector"
        \.connectorId
        HTTP.Query.form(ElasticElasticsearchContracts2.Connector.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_connector"
        HTTP.Query.form(ElasticElasticsearchContracts2.Connector.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_connector"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.ReplaceRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_connector"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.Request.ReplaceRequest.self)
    }
}

extension ElasticElasticsearchContracts2.Connector {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Connector.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeDeleted: Bool?

        public init(includeDeleted: Bool? = nil) {
            self.includeDeleted = includeDeleted
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceConnectorId: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var indexName: String?
        public var isNative: Bool?
        public var language: String?
        public var name: String?
        public var serviceType: String?

        public init(description: String? = nil, indexName: String? = nil, isNative: Bool? = nil, language: String? = nil, name: String? = nil, serviceType: String? = nil) {
            self.description = description
            self.indexName = indexName
            self.isNative = isNative
            self.language = language
            self.name = name
            self.serviceType = serviceType
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var deleteSyncJobs: Bool?
        public var hard: Bool?

        public init(deleteSyncJobs: Bool? = nil, hard: Bool? = nil) {
            self.deleteSyncJobs = deleteSyncJobs
            self.hard = hard
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?
        public var indexName: Elastic.Elasticsearch.IndicesForm?
        public var connectorName: Elastic.Elasticsearch.NamesForm?
        public var serviceType: Elastic.Elasticsearch.NamesForm?
        public var includeDeleted: Bool?
        public var query: String?

        public init(
            from: Int64? = nil,
            size: Int64? = nil,
            indexName: Elastic.Elasticsearch.IndicesForm? = nil,
            connectorName: Elastic.Elasticsearch.NamesForm? = nil,
            serviceType: Elastic.Elasticsearch.NamesForm? = nil,
            includeDeleted: Bool? = nil,
            query: String? = nil
        ) {
            self.from = from
            self.size = size
            self.indexName = indexName
            self.connectorName = connectorName
            self.serviceType = serviceType
            self.includeDeleted = includeDeleted
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var indexName: String?
        public var isNative: Bool?
        public var language: String?
        public var name: String?
        public var serviceType: String?

        public init(description: String? = nil, indexName: String? = nil, isNative: Bool? = nil, language: String? = nil, name: String? = nil, serviceType: String? = nil) {
            self.description = description
            self.indexName = indexName
            self.isNative = isNative
            self.language = language
            self.name = name
            self.serviceType = serviceType
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var indexName: String?
        public var isNative: Bool?
        public var language: String?
        public var name: String?
        public var serviceType: String?

        public init(description: String? = nil, indexName: String? = nil, isNative: Bool? = nil, language: String? = nil, name: String? = nil, serviceType: String? = nil) {
            self.description = description
            self.indexName = indexName
            self.isNative = isNative
            self.language = language
            self.name = name
            self.serviceType = serviceType
        }
    }
}

extension ElasticElasticsearchContracts2.Connector {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Connector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceConnectorId: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts2.Connector.Reply.ReplaceConnectorId.Result
        public var id: String

        public init(result: ElasticElasticsearchContracts2.Connector.Reply.ReplaceConnectorId.Result, id: String) {
            self.result = result
            self.id = id
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Elastic.Elasticsearch.ConnectorConnector]

        public init(count: Int64, results: [Elastic.Elasticsearch.ConnectorConnector]) {
            self.count = count
            self.results = results
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts2.Connector.Reply.Create.Result
        public var id: String

        public init(result: ElasticElasticsearchContracts2.Connector.Reply.Create.Result, id: String) {
            self.result = result
            self.id = id
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceRequest: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts2.Connector.Reply.ReplaceRequest.Result
        public var id: String

        public init(result: ElasticElasticsearchContracts2.Connector.Reply.ReplaceRequest.Result, id: String) {
            self.result = result
            self.id = id
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.Reply.ReplaceConnectorId.Result {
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

extension ElasticElasticsearchContracts2.Connector.Reply.ReplaceConnectorId {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}

extension ElasticElasticsearchContracts2.Connector.Reply.Create.Result {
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

extension ElasticElasticsearchContracts2.Connector.Reply.Create {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}

extension ElasticElasticsearchContracts2.Connector.Reply.ReplaceRequest.Result {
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

extension ElasticElasticsearchContracts2.Connector.Reply.ReplaceRequest {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
