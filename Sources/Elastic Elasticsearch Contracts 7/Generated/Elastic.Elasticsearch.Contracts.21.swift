import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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
    public struct Privilege: Privilege.Interface, Sendable {
        public protocol Interface {
            var builtin: ElasticElasticsearchContracts7.Security.Privilege.Builtin { get }
            func clearCache(application: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Privilege.Reply.ClearCache
            func get(application: String, name: String) async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]]
            func delete(
                application: String,
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.Privilege.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityDeletePrivilegesFoundStatus]]
            func get() async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]]
            func create(
                _ query: ElasticElasticsearchContracts7.Security.Privilege.Request.CreateQuery,
                _ request: [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]]
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityCreatedStatus]]
            func replace(
                _ query: ElasticElasticsearchContracts7.Security.Privilege.Request.ReplaceQuery,
                _ request: [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]]
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityCreatedStatus]]
            func get(application: String) async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]]
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Privilege.ClearCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/privilege"
        \.application
        "_clear_cache"
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.GetApplicationName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/privilege"
        \.application
        \.name
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_security/privilege"
        \.application
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Privilege.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/privilege"
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/privilege"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Privilege.Request.CreateQuery.self)
        HTTP.Body.json([String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]].self)
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/privilege"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Privilege.Request.ReplaceQuery.self)
        HTTP.Body.json([String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]].self)
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.GetApplication: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_security/privilege/_builtin")
        "_security/privilege"
        \.application
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Privilege.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Privilege.Request.DeleteQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Privilege.Request.DeleteQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Privilege.Request.CreateQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Privilege.Request.CreateQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Privilege.Request.ReplaceQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Privilege.Request.ReplaceQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Privilege.Reply {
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

extension ElasticElasticsearchContracts7.Security.Privilege.Request.DeleteQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Request.DeleteQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Request.CreateQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Request.CreateQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Request.ReplaceQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Request.ReplaceQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
