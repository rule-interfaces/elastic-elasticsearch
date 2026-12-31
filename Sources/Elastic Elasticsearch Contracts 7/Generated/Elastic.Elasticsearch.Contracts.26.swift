public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.CrossCluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKey: ApiKey.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Reply.Create
            func replace(
                id: String,
                _ request: ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/cross_cluster/api_key"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/cross_cluster/api_key"
        \.id
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var access: Elastic.Elasticsearch.SecurityAccess
        public var name: String
        public var expiration: Elastic.Elasticsearch.Duration?
        public var metadata: [String: JSON]?
        public var certificateIdentity: String?

        public init(
            access: Elastic.Elasticsearch.SecurityAccess,
            name: String,
            expiration: Elastic.Elasticsearch.Duration? = nil,
            metadata: [String: JSON]? = nil,
            certificateIdentity: String? = nil
        ) {
            self.access = access
            self.name = name
            self.expiration = expiration
            self.metadata = metadata
            self.certificateIdentity = certificateIdentity
        }
    }
}

extension ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var access: Elastic.Elasticsearch.SecurityAccess
        public var expiration: Elastic.Elasticsearch.Duration?
        public var metadata: [String: JSON]?
        public var certificateIdentity: String?

        public init(access: Elastic.Elasticsearch.SecurityAccess, expiration: Elastic.Elasticsearch.Duration? = nil, metadata: [String: JSON]? = nil, certificateIdentity: String? = nil) {
            self.access = access
            self.expiration = expiration
            self.metadata = metadata
            self.certificateIdentity = certificateIdentity
        }
    }
}

extension ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Reply {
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

extension ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var updated: Bool

        public init(updated: Bool) {
            self.updated = updated
        }
    }
}
