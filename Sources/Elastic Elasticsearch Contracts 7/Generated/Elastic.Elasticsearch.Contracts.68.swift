public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ssl: Ssl.Interface, Sendable {
        public protocol Interface {
            var certificates: ElasticElasticsearchContracts7.Ssl.Certificates { get }
        }
    }
}

extension ElasticElasticsearchContracts7.Ssl: HTTP.Interface {}
