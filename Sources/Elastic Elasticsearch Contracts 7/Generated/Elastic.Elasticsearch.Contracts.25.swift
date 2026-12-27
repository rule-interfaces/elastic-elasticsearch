public import Elastic_Elasticsearch_Types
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
    public struct Service: Service.Interface, Sendable {
        public protocol Interface {
            var credential: ElasticElasticsearchContracts7.Security.Service.Credential { get }
            func get(
                namespace: String,
                service: String,
                _ query: ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountInfo]
            func replace(
                namespace: String,
                service: String,
                _ query: ElasticElasticsearchContracts7.Security.Service.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts7.Security.Service.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Reply.Replace
            func delete(
                namespace: String,
                service: String,
                _ query: ElasticElasticsearchContracts7.Security.Service.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Reply.Delete
            func get(
                namespace: String,
                _ query: ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountInfo]
            func get(
                _ query: ElasticElasticsearchContracts7.Security.Service.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountInfo]
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Service.GetNamespaceService: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/service"
        \.namespace
        \.service
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/service"
        \.namespace
        \.service
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Service.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Service.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_security/service"
        \.namespace
        \.service
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Service.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Service.GetNamespaceQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/service"
        \.namespace
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Service.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/service"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Service {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Service.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNamespaceServiceQuery: Hashable, Sendable, Form.Coded {
        public var type: ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue?
        public var withProfileUid: Bool?

        public init(type: ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue? = nil, withProfileUid: Bool? = nil) {
            self.type = type
            self.withProfileUid = withProfileUid
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Service.Request.ReplaceQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Service.Request.ReplaceQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var roles: [String]
        public var enabled: Bool?
        public var description: String?

        public init(roles: [String], enabled: Bool? = nil, description: String? = nil) {
            self.roles = roles
            self.enabled = enabled
            self.description = description
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Service.Request.DeleteQuery.Refresh?
        public var force: Bool?

        public init(refresh: ElasticElasticsearchContracts7.Security.Service.Request.DeleteQuery.Refresh? = nil, force: Bool? = nil) {
            self.refresh = refresh
            self.force = force
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNamespaceQuery: Hashable, Sendable, Form.Coded {
        public var type: ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue?
        public var withProfileUid: Bool?

        public init(type: ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue? = nil, withProfileUid: Bool? = nil) {
            self.type = type
            self.withProfileUid = withProfileUid
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue?
        public var withProfileUid: Bool?

        public init(type: ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue? = nil, withProfileUid: Bool? = nil) {
            self.type = type
            self.withProfileUid = withProfileUid
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Service.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: Bool

        public init(created: Bool) {
            self.created = created
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var found: Bool

        public init(found: Bool) {
            self.found = found
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue.Choice {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue.List {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue.List.fields), node) {
                    return .list(value)
                }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case builtIn = "built_in"
        case userManaged = "user_managed"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case builtIn = "built_in"
        case userManaged = "user_managed"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery {
    public indirect enum TypeValue: Hashable, Sendable, Form.Coded {
        case choice(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue.Choice)
        case list([ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue.List])
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.ReplaceQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.ReplaceQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.DeleteQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.DeleteQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue.Choice {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue.List {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case builtIn = "built_in"
        case userManaged = "user_managed"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case builtIn = "built_in"
        case userManaged = "user_managed"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery {
    public indirect enum TypeValue: Hashable, Sendable, Form.Coded {
        case choice(ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue.Choice)
        case list([ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue.List])
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue.Choice {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue.List {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case builtIn = "built_in"
        case userManaged = "user_managed"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case builtIn = "built_in"
        case userManaged = "user_managed"
    }
}

extension ElasticElasticsearchContracts7.Security.Service.Request.GetQuery {
    public indirect enum TypeValue: Hashable, Sendable, Form.Coded {
        case choice(ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue.Choice)
        case list([ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue.List])
    }
}
