public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resolve: Resolve.Interface, Sendable {
        public protocol Interface {
            var cluster: ElasticElasticsearchContracts3.Resolve.Cluster { get }
            var index: ElasticElasticsearchContracts3.Resolve.Index { get }
        }
    }
}

extension ElasticElasticsearchContracts3.Resolve: HTTP.Interface {}
