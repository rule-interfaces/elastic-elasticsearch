public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graph: Graph.Interface, Sendable {
        public protocol Interface {
            var explore: ElasticElasticsearchContracts2.Graph.Explore { get }
        }
    }
}

extension ElasticElasticsearchContracts2.Graph: HTTP.Interface {}
