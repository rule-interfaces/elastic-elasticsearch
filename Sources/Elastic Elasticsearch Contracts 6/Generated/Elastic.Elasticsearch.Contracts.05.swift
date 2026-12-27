public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts6.Nodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts6.Nodes.Usage.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesUsageResponseBase
            func get(
                nodeId: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Usage.Request.GetNodeIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesUsageResponseBase
            func get(
                metric: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Usage.Request.GetMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesUsageResponseBase
            func get(
                nodeId: String,
                metric: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Usage.Request.GetNodeIdMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesUsageResponseBase
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Usage: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Nodes.Usage.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_nodes/usage"
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Usage.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Usage.GetNodeIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_nodes/stats/{}", "_nodes/usage/{}")
        "_nodes"
        \.nodeId
        "usage"
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Usage.Request.GetNodeIdQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Usage.GetMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_nodes/usage"
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Usage.Request.GetMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Usage.GetNodeIdMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_nodes/stats/{}/{}")
        "_nodes"
        \.nodeId
        "usage"
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Usage.Request.GetNodeIdMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Usage {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Nodes.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNodeIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMetricQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNodeIdMetricQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}
