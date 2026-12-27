public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6.Prometheus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var api: ElasticElasticsearchContracts6.Prometheus.Metrics.Api { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Metrics: HTTP.Interface {}
