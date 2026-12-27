public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6.Prometheus.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Label: Label.Interface, Sendable {
        public protocol Interface {
            var values: ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label: HTTP.Interface {}
