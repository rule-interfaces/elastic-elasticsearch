public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var explain: ElasticElasticsearchContracts3.Lifecycle.Explain { get }
            var stats: ElasticElasticsearchContracts3.Lifecycle.Stats { get }
        }
    }
}

extension ElasticElasticsearchContracts3.Lifecycle: HTTP.Interface {}
