public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prometheus: Prometheus.Interface, Sendable {
        public protocol Interface {
            var api: ElasticElasticsearchContracts6.Prometheus.Api { get }
            var metrics: ElasticElasticsearchContracts6.Prometheus.Metrics { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus: HTTP.Interface {}
