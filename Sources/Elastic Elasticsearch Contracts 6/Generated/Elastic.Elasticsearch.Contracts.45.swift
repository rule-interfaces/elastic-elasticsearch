public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchableSnapshots: SearchableSnapshots.Interface, Sendable {
        public protocol Interface {
            var cache: ElasticElasticsearchContracts6.SearchableSnapshots.Cache { get }
            var stats: ElasticElasticsearchContracts6.SearchableSnapshots.Stats { get }
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots: HTTP.Interface {}
