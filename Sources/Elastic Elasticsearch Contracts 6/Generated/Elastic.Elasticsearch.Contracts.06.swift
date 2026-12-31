public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            var repositoriesMetering: ElasticElasticsearchContracts6.Nodes.RepositoriesMetering { get }
            var hotThreads: ElasticElasticsearchContracts6.Nodes.HotThreads { get }
            var reloadSecureSettings: ElasticElasticsearchContracts6.Nodes.ReloadSecureSettings { get }
            var stats: ElasticElasticsearchContracts6.Nodes.Stats { get }
            var usage: ElasticElasticsearchContracts6.Nodes.Usage { get }
            func get(_ query: ElasticElasticsearchContracts6.Nodes.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesInfoResponseBase
            func get(nodeId: String, _ query: ElasticElasticsearchContracts6.Nodes.Request.GetNodeIdQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesInfoResponseBase
            func get(metric: String, _ query: ElasticElasticsearchContracts6.Nodes.Request.GetMetricQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesInfoResponseBase
            func get(
                nodeId: String,
                metric: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Request.GetNodeIdMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesInfoResponseBase
            func reloadSecureSettingsNodeId(
                nodeId: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Request.ReloadSecureSettingsNodeIdQuery,
                _ request: ElasticElasticsearchContracts6.Nodes.Request.ReloadSecureSettingsNodeId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesReloadSecureSettingsResponseBase
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Nodes.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_nodes"
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.GetNodeIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_nodes/hot_threads", "_nodes/stats", "_nodes/usage")
        "_nodes"
        \.nodeId
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Request.GetNodeIdQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.GetMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_nodes/hot_threads", "_nodes/stats", "_nodes/usage")
        "_nodes"
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Request.GetMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.GetNodeIdMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_nodes/stats/{}", "_nodes/usage/{}", "_nodes/{}/_repositories_metering", "_nodes/{}/hot_threads", "_nodes/{}/stats", "_nodes/{}/usage")
        "_nodes"
        \.nodeId
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Request.GetNodeIdMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.ReloadSecureSettingsNodeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_nodes"
        \.nodeId
        "reload_secure_settings"
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Request.ReloadSecureSettingsNodeIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Nodes.Request.ReloadSecureSettingsNodeId.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var timeout: String?

        public init(flatSettings: Bool? = nil, timeout: String? = nil) {
            self.flatSettings = flatSettings
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNodeIdQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var timeout: String?

        public init(flatSettings: Bool? = nil, timeout: String? = nil) {
            self.flatSettings = flatSettings
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMetricQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var timeout: String?

        public init(flatSettings: Bool? = nil, timeout: String? = nil) {
            self.flatSettings = flatSettings
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNodeIdMetricQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var timeout: String?

        public init(flatSettings: Bool? = nil, timeout: String? = nil) {
            self.flatSettings = flatSettings
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReloadSecureSettingsNodeIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReloadSecureSettingsNodeId: Hashable, Sendable, JSON.Coded {
        public var secureSettingsPassword: String?

        public init(secureSettingsPassword: String? = nil) {
            self.secureSettingsPassword = secureSettingsPassword
        }
    }
}
