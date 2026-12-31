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
    public struct RoleMapping: RoleMapping.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityRoleMapping]
            func post(
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.RoleMapping.Request.PostQuery,
                _ request: ElasticElasticsearchContracts7.Security.RoleMapping.Request.Post
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.RoleMapping.Reply.Post
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.RoleMapping.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts7.Security.RoleMapping.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.RoleMapping.Reply.Replace
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.RoleMapping.Reply.Delete
            func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityRoleMapping]
        }
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.RoleMapping.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/role_mapping"
        \.name
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/role_mapping"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.RoleMapping.Request.PostQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.RoleMapping.Request.Post.self)
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/role_mapping"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.RoleMapping.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.RoleMapping.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_security/role_mapping"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/role_mapping"
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.PostQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.PostQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var metadata: [String: JSON]?
        public var roles: [String]?
        public var roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]?
        public var rules: Elastic.Elasticsearch.SecurityRoleMappingRule?
        public var runAs: [String]?

        public init(
            enabled: Bool? = nil,
            metadata: [String: JSON]? = nil,
            roles: [String]? = nil,
            roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]? = nil,
            rules: Elastic.Elasticsearch.SecurityRoleMappingRule? = nil,
            runAs: [String]? = nil
        ) {
            self.enabled = enabled
            self.metadata = metadata
            self.roles = roles
            self.roleTemplates = roleTemplates
            self.rules = rules
            self.runAs = runAs
        }
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.ReplaceQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.ReplaceQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var metadata: [String: JSON]?
        public var roles: [String]?
        public var roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]?
        public var rules: Elastic.Elasticsearch.SecurityRoleMappingRule?
        public var runAs: [String]?

        public init(
            enabled: Bool? = nil,
            metadata: [String: JSON]? = nil,
            roles: [String]? = nil,
            roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]? = nil,
            rules: Elastic.Elasticsearch.SecurityRoleMappingRule? = nil,
            runAs: [String]? = nil
        ) {
            self.enabled = enabled
            self.metadata = metadata
            self.roles = roles
            self.roleTemplates = roleTemplates
            self.rules = rules
            self.runAs = runAs
        }
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var roleMapping: Elastic.Elasticsearch.SecurityCreatedStatus
        public var created: Bool?

        public init(roleMapping: Elastic.Elasticsearch.SecurityCreatedStatus, created: Bool? = nil) {
            self.roleMapping = roleMapping
            self.created = created
        }
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var roleMapping: Elastic.Elasticsearch.SecurityCreatedStatus
        public var created: Bool?

        public init(roleMapping: Elastic.Elasticsearch.SecurityCreatedStatus, created: Bool? = nil) {
            self.roleMapping = roleMapping
            self.created = created
        }
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var found: Bool

        public init(found: Bool) {
            self.found = found
        }
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request.PostQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request.PostQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request.ReplaceQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request.ReplaceQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
