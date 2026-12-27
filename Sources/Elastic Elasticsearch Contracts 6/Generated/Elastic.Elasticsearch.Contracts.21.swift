public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6.Prometheus.Metrics.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var write: ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1.Write { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Metrics.Api.V1: HTTP.Interface {}
