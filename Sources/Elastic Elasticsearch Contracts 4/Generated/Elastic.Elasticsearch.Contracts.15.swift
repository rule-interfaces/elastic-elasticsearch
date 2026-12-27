public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts4.Ingest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Geoip: Geoip.Interface, Sendable {
        public protocol Interface {
            var database: ElasticElasticsearchContracts4.Ingest.Geoip.Database { get }
            var stats: ElasticElasticsearchContracts4.Ingest.Geoip.Stats { get }
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Geoip: HTTP.Interface {}
