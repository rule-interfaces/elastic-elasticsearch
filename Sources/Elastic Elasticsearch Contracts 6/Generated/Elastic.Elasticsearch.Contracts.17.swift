public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6.Prometheus.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            var buildinfo: ElasticElasticsearchContracts6.Prometheus.Api.V1.Status.Buildinfo { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Status: HTTP.Interface {}
