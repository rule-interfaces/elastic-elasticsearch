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

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realm: Realm.Interface, Sendable {
        public protocol Interface {
            func clearCache(
                realms: String,
                _ query: ElasticElasticsearchContracts7.Security.Realm.Request.ClearCacheQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Realm.Reply.ClearCache
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Realm: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Realm.ClearCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/realm"
        \.realms
        "_clear_cache"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Realm.Request.ClearCacheQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Realm {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Realm.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ClearCacheQuery: Hashable, Sendable, Form.Coded {
        public var usernames: [String]?

        public init(usernames: [String]? = nil) {
            self.usernames = usernames
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Realm {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Realm.Reply {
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
