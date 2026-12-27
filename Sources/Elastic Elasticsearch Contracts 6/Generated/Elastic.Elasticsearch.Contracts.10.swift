public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts6.Prometheus.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Reply.GetQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Reply.GetIndex
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus/api/v1/metadata"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus"
        \.index
        "api/v1/metadata"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metric: String?
        public var limit: Int64?
        public var limitPerMetric: Int64?

        public init(metric: String? = nil, limit: Int64? = nil, limitPerMetric: Int64? = nil) {
            self.metric = metric
            self.limit = limit
            self.limitPerMetric = limitPerMetric
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var metric: String?
        public var limit: Int64?
        public var limitPerMetric: Int64?

        public init(metric: String? = nil, limit: Int64? = nil, limitPerMetric: Int64? = nil) {
            self.metric = metric
            self.limit = limit
            self.limitPerMetric = limitPerMetric
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: [String: [Elastic.Elasticsearch.PrometheusMetadataMetricMetadata]]
        public var warnings: [String]?

        public init(status: String, data: [String: [Elastic.Elasticsearch.PrometheusMetadataMetricMetadata]], warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: [String: [Elastic.Elasticsearch.PrometheusMetadataMetricMetadata]]
        public var warnings: [String]?

        public init(status: String, data: [String: [Elastic.Elasticsearch.PrometheusMetadataMetricMetadata]], warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}
