public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cache: Cache.Interface, Sendable {
        public protocol Interface {
            var clear: ElasticElasticsearchContracts3.Cache.Clear { get }
        }
    }
}

extension ElasticElasticsearchContracts3.Cache: HTTP.Interface {}
