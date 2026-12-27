import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts7.Security.Service.Credential {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func clearCache(
                namespace: String,
                service: String,
                name: String
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.ClearCache
            func post(
                namespace: String,
                service: String,
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.PostQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.Post
            func replace(
                namespace: String,
                service: String,
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.ReplaceQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.Replace
            func delete(
                namespace: String,
                service: String,
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.Delete
            func create(
                namespace: String,
                service: String,
                _ query: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.CreateQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.ClearCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/service"
        \.namespace
        \.service
        "credential/token"
        \.name
        "_clear_cache"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/service"
        \.namespace
        \.service
        "credential/token"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.PostQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/service"
        \.namespace
        \.service
        "credential/token"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.ReplaceQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_security/service"
        \.namespace
        \.service
        "credential/token"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/service"
        \.namespace
        \.service
        "credential/token"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.CreateQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.PostQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.PostQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.ReplaceQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.ReplaceQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.DeleteQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.DeleteQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.CreateQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.CreateQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply {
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

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var created: Bool
        public var token: Elastic.Elasticsearch.SecurityCreateServiceTokenToken

        public init(created: Bool, token: Elastic.Elasticsearch.SecurityCreateServiceTokenToken) {
            self.created = created
            self.token = token
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: Bool
        public var token: Elastic.Elasticsearch.SecurityCreateServiceTokenToken

        public init(created: Bool, token: Elastic.Elasticsearch.SecurityCreateServiceTokenToken) {
            self.created = created
            self.token = token
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var found: Bool

        public init(found: Bool) {
            self.found = found
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: Bool
        public var token: Elastic.Elasticsearch.SecurityCreateServiceTokenToken

        public init(created: Bool, token: Elastic.Elasticsearch.SecurityCreateServiceTokenToken) {
            self.created = created
            self.token = token
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.PostQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.PostQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.ReplaceQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.ReplaceQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.DeleteQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.DeleteQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.CreateQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.CreateQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
