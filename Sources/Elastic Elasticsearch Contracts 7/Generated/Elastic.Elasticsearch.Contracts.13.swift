import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKey: ApiKey.Interface, Sendable {
        public protocol Interface {
            var bulkUpdate: ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate { get }
            var clone: ElasticElasticsearchContracts7.Security.ApiKey.Clone { get }
            var grant: ElasticElasticsearchContracts7.Security.ApiKey.Grant { get }
            func clearCache(ids: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.ClearCache
            func get(_ query: ElasticElasticsearchContracts7.Security.ApiKey.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.Get
            func create(
                _ query: ElasticElasticsearchContracts7.Security.ApiKey.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts7.Security.ApiKey.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.Create
            func replace(
                _ query: ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery2,
                _ request: ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.ReplaceQuery
            func delete(
                _ request: ElasticElasticsearchContracts7.Security.ApiKey.Request.Delete
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.Delete
            func replace(
                id: String,
                _ request: ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.ReplaceId
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.ApiKey.ClearCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/api_key"
        \.ids
        "_clear_cache"
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/api_key"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.ApiKey.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/api_key"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.ApiKey.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.ApiKey.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.ReplaceQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/api_key"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_security/api_key"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.ApiKey.Request.Delete.self)
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.ReplaceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_security/api_key/clone")
        "_security/api_key"
        \.id
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceId.self)
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var name: String?
        public var owner: Bool?
        public var realmName: String?
        public var username: String?
        public var withLimitedBy: Bool?
        public var activeOnly: Bool?
        public var withProfileUid: Bool?

        public init(
            id: String? = nil,
            name: String? = nil,
            owner: Bool? = nil,
            realmName: String? = nil,
            username: String? = nil,
            withLimitedBy: Bool? = nil,
            activeOnly: Bool? = nil,
            withProfileUid: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.owner = owner
            self.realmName = realmName
            self.username = username
            self.withLimitedBy = withLimitedBy
            self.activeOnly = activeOnly
            self.withProfileUid = withProfileUid
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.ApiKey.Request.CreateQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.ApiKey.Request.CreateQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var expiration: Elastic.Elasticsearch.Duration?
        public var roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]?
        public var metadata: [String: JSON]?

        public init(name: String, expiration: Elastic.Elasticsearch.Duration? = nil, roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil, metadata: [String: JSON]? = nil) {
            self.name = name
            self.expiration = expiration
            self.roleDescriptors = roleDescriptors
            self.metadata = metadata
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery2: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery2.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery2.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceQuery: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var expiration: Elastic.Elasticsearch.Duration?
        public var roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]?
        public var metadata: [String: JSON]?

        public init(name: String, expiration: Elastic.Elasticsearch.Duration? = nil, roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil, metadata: [String: JSON]? = nil) {
            self.name = name
            self.expiration = expiration
            self.roleDescriptors = roleDescriptors
            self.metadata = metadata
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var ids: [String]?
        public var name: String?
        public var owner: Bool?
        public var realmName: String?
        public var username: String?

        public init(id: String? = nil, ids: [String]? = nil, name: String? = nil, owner: Bool? = nil, realmName: String? = nil, username: String? = nil) {
            self.id = id
            self.ids = ids
            self.name = name
            self.owner = owner
            self.realmName = realmName
            self.username = username
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceId: Hashable, Sendable, JSON.Coded {
        public var roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]?
        public var metadata: [String: JSON]?
        public var expiration: Elastic.Elasticsearch.Duration?

        public init(roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil, metadata: [String: JSON]? = nil, expiration: Elastic.Elasticsearch.Duration? = nil) {
            self.roleDescriptors = roleDescriptors
            self.metadata = metadata
            self.expiration = expiration
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearCache: Hashable, Sendable, JSON.Coded {
        @Named("_nodes")
        public var nodes2: Elastic.Elasticsearch.NodeStatistics
        public var clusterName: String
        public var nodes: [String: Elastic.Elasticsearch.SecurityClusterNode]

        public init(nodes2: Elastic.Elasticsearch.NodeStatistics, clusterName: String, nodes: [String: Elastic.Elasticsearch.SecurityClusterNode]) {
            self.nodes2 = nodes2
            self.clusterName = clusterName
            self.nodes = nodes
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var apiKeys: [Elastic.Elasticsearch.SecurityApiKey]

        public init(apiKeys: [Elastic.Elasticsearch.SecurityApiKey]) {
            self.apiKeys = apiKeys
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var id: String
        public var name: String
        public var encoded: String
        public var expiration: Int64?

        public init(apiKey: String, id: String, name: String, encoded: String, expiration: Int64? = nil) {
            self.apiKey = apiKey
            self.id = id
            self.name = name
            self.encoded = encoded
            self.expiration = expiration
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceQuery: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var id: String
        public var name: String
        public var encoded: String
        public var expiration: Int64?

        public init(apiKey: String, id: String, name: String, encoded: String, expiration: Int64? = nil) {
            self.apiKey = apiKey
            self.id = id
            self.name = name
            self.encoded = encoded
            self.expiration = expiration
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errorCount: Int64
        public var invalidatedApiKeys: [String]
        public var previouslyInvalidatedApiKeys: [String]
        public var errorDetails: [Elastic.Elasticsearch.ErrorCause]?

        public init(errorCount: Int64, invalidatedApiKeys: [String], previouslyInvalidatedApiKeys: [String], errorDetails: [Elastic.Elasticsearch.ErrorCause]? = nil) {
            self.errorCount = errorCount
            self.invalidatedApiKeys = invalidatedApiKeys
            self.previouslyInvalidatedApiKeys = previouslyInvalidatedApiKeys
            self.errorDetails = errorDetails
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceId: Hashable, Sendable, JSON.Coded {
        public var updated: Bool

        public init(updated: Bool) {
            self.updated = updated
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request.CreateQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request.CreateQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery2.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery2 {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
