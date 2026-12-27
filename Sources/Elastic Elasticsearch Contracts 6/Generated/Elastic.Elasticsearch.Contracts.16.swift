public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Status {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Buildinfo: Buildinfo.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.Reply.Get
            func get(index: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.Reply.GetIndex
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus/api/v1/status/buildinfo"
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus"
        \.index
        "api/v1/status/buildinfo"
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: Elastic.Elasticsearch.PrometheusStatusBuildinfoBuildInfo

        public init(status: String, data: Elastic.Elasticsearch.PrometheusStatusBuildinfoBuildInfo) {
            self.status = status
            self.data = data
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: Elastic.Elasticsearch.PrometheusStatusBuildinfoBuildInfo

        public init(status: String, data: Elastic.Elasticsearch.PrometheusStatusBuildinfoBuildInfo) {
            self.status = status
            self.data = data
        }
    }
}
