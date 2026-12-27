public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ingest: Ingest.Interface, Sendable {
        public protocol Interface {
            var geoip: ElasticElasticsearchContracts4.Ingest.Geoip { get }
            var ipLocation: ElasticElasticsearchContracts4.Ingest.IpLocation { get }
            var pipeline: ElasticElasticsearchContracts4.Ingest.Pipeline { get }
            var processor: ElasticElasticsearchContracts4.Ingest.Processor { get }
            var simulate: ElasticElasticsearchContracts4.Ingest.Simulate { get }
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest: HTTP.Interface {}
