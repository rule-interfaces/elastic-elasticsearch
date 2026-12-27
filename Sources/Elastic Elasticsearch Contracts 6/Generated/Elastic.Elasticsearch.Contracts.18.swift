public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6.Prometheus.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var label: ElasticElasticsearchContracts6.Prometheus.Api.V1.Label { get }
            var labels: ElasticElasticsearchContracts6.Prometheus.Api.V1.Labels { get }
            var metadata: ElasticElasticsearchContracts6.Prometheus.Api.V1.Metadata { get }
            var query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Query { get }
            var queryExemplars: ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryExemplars { get }
            var queryRange: ElasticElasticsearchContracts6.Prometheus.Api.V1.QueryRange { get }
            var write: ElasticElasticsearchContracts6.Prometheus.Api.V1.Write { get }
            var series: ElasticElasticsearchContracts6.Prometheus.Api.V1.Series { get }
            var status: ElasticElasticsearchContracts6.Prometheus.Api.V1.Status { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1: HTTP.Interface {}
