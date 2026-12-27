public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts4.Ingest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpLocation: IpLocation.Interface, Sendable {
        public protocol Interface {
            var database: ElasticElasticsearchContracts4.Ingest.IpLocation.Database { get }
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.IpLocation: HTTP.Interface {}
