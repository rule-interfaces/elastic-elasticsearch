public import Elastic_Elasticsearch_Types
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
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            var activate: ElasticElasticsearchContracts7.Security.Profile.Activate { get }
            var disable: ElasticElasticsearchContracts7.Security.Profile.Disable { get }
            var enable: ElasticElasticsearchContracts7.Security.Profile.Enable { get }
            var hasPrivileges: ElasticElasticsearchContracts7.Security.Profile.HasPrivileges { get }
            var suggest: ElasticElasticsearchContracts7.Security.Profile.Suggest { get }
            var data: ElasticElasticsearchContracts7.Security.Profile.Data { get }
            func get(
                uid: String,
                _ query: ElasticElasticsearchContracts7.Security.Profile.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_security/profile/_has_privileges", "_security/profile/_suggest")
        "_security/profile"
        \.uid
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Profile.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Profile.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var data: ElasticElasticsearchContracts7.Security.Profile.Request.GetQuery.Data?

        public init(data: ElasticElasticsearchContracts7.Security.Profile.Request.GetQuery.Data? = nil) {
            self.data = data
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Profile.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var profiles: [Elastic.Elasticsearch.SecurityUserProfileWithMetadata]
        public var errors: Elastic.Elasticsearch.SecurityGetUserProfileGetUserProfileErrors?

        public init(profiles: [Elastic.Elasticsearch.SecurityUserProfileWithMetadata], errors: Elastic.Elasticsearch.SecurityGetUserProfileGetUserProfileErrors? = nil) {
            self.profiles = profiles
            self.errors = errors
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Request.GetQuery.Data {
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

extension ElasticElasticsearchContracts7.Security.Profile.Request.GetQuery {
    public indirect enum Data: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
