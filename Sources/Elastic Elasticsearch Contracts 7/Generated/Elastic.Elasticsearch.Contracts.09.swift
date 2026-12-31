import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Role: Role.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts7.Security.Role.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetRoleRole]
            func create(
                _ query: ElasticElasticsearchContracts7.Security.Role.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts7.Security.Role.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.Create
            func delete(
                _ query: ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery2,
                _ request: ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.DeleteQuery
            func clearCache(name: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.ClearCache
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.Role.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetRoleRole]
            func post(
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.Role.Request.PostQuery,
                _ request: ElasticElasticsearchContracts7.Security.Role.Request.Post
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.Post
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.Role.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts7.Security.Role.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.Replace
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.DeleteName
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Role.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/role"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Role.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/role"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Role.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Role.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Role.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_security/role"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Role.ClearCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/role"
        \.name
        "_clear_cache"
    }
}

extension ElasticElasticsearchContracts7.Security.Role.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/role"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Role.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/role"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Role.Request.PostQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Role.Request.Post.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/role"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Role.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Role.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Role.DeleteName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_security/role"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Role {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeImplicit: Bool?

        public init(includeImplicit: Bool? = nil) {
            self.includeImplicit = includeImplicit
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Role.Request.CreateQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Role.Request.CreateQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roles: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]

        public init(roles: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]) {
            self.roles = roles
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery2: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery2.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery2.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQuery: Hashable, Sendable, JSON.Coded {
        public var names: [String]

        public init(names: [String]) {
            self.names = names
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var includeImplicit: Bool?

        public init(includeImplicit: Bool? = nil) {
            self.includeImplicit = includeImplicit
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Role.Request.PostQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Role.Request.PostQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]?
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]?
        public var global: [String: JSON]?
        public var indices: [Elastic.Elasticsearch.SecurityIndicesPrivileges]?
        public var remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]?
        public var remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]?
        public var metadata: [String: JSON]?
        public var runAs: [String]?
        public var description: String?
        public var transientMetadata: [String: JSON]?

        public init(
            applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]? = nil,
            cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
            global: [String: JSON]? = nil,
            indices: [Elastic.Elasticsearch.SecurityIndicesPrivileges]? = nil,
            remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]? = nil,
            remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]? = nil,
            metadata: [String: JSON]? = nil,
            runAs: [String]? = nil,
            description: String? = nil,
            transientMetadata: [String: JSON]? = nil
        ) {
            self.applications = applications
            self.cluster = cluster
            self.global = global
            self.indices = indices
            self.remoteIndices = remoteIndices
            self.remoteCluster = remoteCluster
            self.metadata = metadata
            self.runAs = runAs
            self.description = description
            self.transientMetadata = transientMetadata
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Role.Request.ReplaceQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Role.Request.ReplaceQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]?
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]?
        public var global: [String: JSON]?
        public var indices: [Elastic.Elasticsearch.SecurityIndicesPrivileges]?
        public var remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]?
        public var remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]?
        public var metadata: [String: JSON]?
        public var runAs: [String]?
        public var description: String?
        public var transientMetadata: [String: JSON]?

        public init(
            applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]? = nil,
            cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
            global: [String: JSON]? = nil,
            indices: [Elastic.Elasticsearch.SecurityIndicesPrivileges]? = nil,
            remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]? = nil,
            remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]? = nil,
            metadata: [String: JSON]? = nil,
            runAs: [String]? = nil,
            description: String? = nil,
            transientMetadata: [String: JSON]? = nil
        ) {
            self.applications = applications
            self.cluster = cluster
            self.global = global
            self.indices = indices
            self.remoteIndices = remoteIndices
            self.remoteCluster = remoteCluster
            self.metadata = metadata
            self.runAs = runAs
            self.description = description
            self.transientMetadata = transientMetadata
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteNameQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Role.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: [String]?
        public var updated: [String]?
        public var noop: [String]?
        public var errors: Elastic.Elasticsearch.SecurityBulkError?

        public init(created: [String]? = nil, updated: [String]? = nil, noop: [String]? = nil, errors: Elastic.Elasticsearch.SecurityBulkError? = nil) {
            self.created = created
            self.updated = updated
            self.noop = noop
            self.errors = errors
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQuery: Hashable, Sendable, JSON.Coded {
        public var deleted: [String]?
        public var notFound: [String]?
        public var errors: Elastic.Elasticsearch.SecurityBulkError?

        public init(deleted: [String]? = nil, notFound: [String]? = nil, errors: Elastic.Elasticsearch.SecurityBulkError? = nil) {
            self.deleted = deleted
            self.notFound = notFound
            self.errors = errors
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Reply {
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

extension ElasticElasticsearchContracts7.Security.Role.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var role: Elastic.Elasticsearch.SecurityCreatedStatus

        public init(role: Elastic.Elasticsearch.SecurityCreatedStatus) {
            self.role = role
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var role: Elastic.Elasticsearch.SecurityCreatedStatus

        public init(role: Elastic.Elasticsearch.SecurityCreatedStatus) {
            self.role = role
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteName: Hashable, Sendable, JSON.Coded {
        public var found: Bool

        public init(found: Bool) {
            self.found = found
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.CreateQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.CreateQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery2.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery2 {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.PostQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.PostQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.ReplaceQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.ReplaceQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
