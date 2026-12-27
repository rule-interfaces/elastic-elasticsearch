public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fleet: Fleet.Interface, Sendable {
        public protocol Interface {
            var globalCheckpoints: ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints { get }
            var fleetMsearch: ElasticElasticsearchContracts2.Fleet.FleetMsearch { get }
            var fleetSearch: ElasticElasticsearchContracts2.Fleet.FleetSearch { get }
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet: HTTP.Interface {}
