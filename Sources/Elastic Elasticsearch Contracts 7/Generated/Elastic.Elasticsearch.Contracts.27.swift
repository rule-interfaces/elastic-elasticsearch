public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CrossCluster: CrossCluster.Interface, Sendable {
        public protocol Interface {
            var apiKey: ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey { get }
        }
    }
}

extension ElasticElasticsearchContracts7.Security.CrossCluster: HTTP.Interface {}
