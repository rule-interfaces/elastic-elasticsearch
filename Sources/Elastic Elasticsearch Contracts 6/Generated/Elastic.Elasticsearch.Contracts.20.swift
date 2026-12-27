public import Byte
public import Elastic_Elasticsearch_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Write: Write.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(dataset: String, _ request: [Byte]) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func callAsFunction(dataset: String, namespace: String, _ request: [Byte]) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1.Write: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1.Write.DatasetRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_prometheus/metrics"
        \.dataset
        "api/v1/write"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-protobuf"))
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1.Write.DatasetNamespace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_prometheus/metrics"
        \.dataset
        \.namespace
        "api/v1/write"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-protobuf"))
    }
}
