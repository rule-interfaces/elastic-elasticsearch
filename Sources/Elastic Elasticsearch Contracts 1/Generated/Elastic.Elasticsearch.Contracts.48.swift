public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts1.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Allocation: Allocation.Interface, Sendable {
        public protocol Interface {
            var explain: ElasticElasticsearchContracts1.Cluster.Allocation.Explain { get }
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Allocation: HTTP.Interface {}
