public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6.SearchableSnapshots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cache: Cache.Interface, Sendable {
        public protocol Interface {
            var stats: ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats { get }
            var clear: ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear { get }
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache: HTTP.Interface {}
