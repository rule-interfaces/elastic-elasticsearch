public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Encryption: Encryption.Interface, Sendable {
        public protocol Interface {
            var reset: ElasticElasticsearchContracts2.Encryption.Reset { get }
        }
    }
}

extension ElasticElasticsearchContracts2.Encryption: HTTP.Interface {}
