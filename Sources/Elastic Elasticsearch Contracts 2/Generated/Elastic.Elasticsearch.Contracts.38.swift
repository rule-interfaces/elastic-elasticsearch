public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enrich: Enrich.Interface, Sendable {
        public protocol Interface {
            var policy: ElasticElasticsearchContracts2.Enrich.Policy { get }
            var stats: ElasticElasticsearchContracts2.Enrich.Stats { get }
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich: HTTP.Interface {}
