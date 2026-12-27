public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts3.Resolve {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cluster: Cluster.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts3.Resolve.Cluster.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesResolveClusterResolveClusterInfo]
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.Resolve.Cluster.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesResolveClusterResolveClusterInfo]
        }
    }
}

extension ElasticElasticsearchContracts3.Resolve.Cluster: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Resolve.Cluster.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_resolve/cluster"
        HTTP.Query.form(ElasticElasticsearchContracts3.Resolve.Cluster.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Resolve.Cluster.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_resolve/cluster"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Resolve.Cluster.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Resolve.Cluster {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Resolve.Cluster.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var timeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            timeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.Resolve.Cluster.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var timeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            timeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.timeout = timeout
        }
    }
}
