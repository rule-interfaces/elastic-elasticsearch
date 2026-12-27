public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6.Prometheus.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var v1: ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1 { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Metrics.Api: HTTP.Interface {}
