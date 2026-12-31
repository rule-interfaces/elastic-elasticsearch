public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.ApiKey {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkUpdate: BulkUpdate.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/api_key/_bulk_update"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Request.Create.Ids
        public var expiration: Elastic.Elasticsearch.Duration?
        public var metadata: [String: JSON]?
        public var roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]?

        public init(
            ids: ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Request.Create.Ids,
            expiration: Elastic.Elasticsearch.Duration? = nil,
            metadata: [String: JSON]? = nil,
            roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil
        ) {
            self.ids = ids
            self.expiration = expiration
            self.metadata = metadata
            self.roleDescriptors = roleDescriptors
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var noops: [String]
        public var updated: [String]
        public var errors: Elastic.Elasticsearch.SecurityBulkError?

        public init(noops: [String], updated: [String], errors: Elastic.Elasticsearch.SecurityBulkError? = nil) {
            self.noops = noops
            self.updated = updated
            self.errors = errors
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Request.Create.Ids {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Request.Create {
    public enum Ids: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
