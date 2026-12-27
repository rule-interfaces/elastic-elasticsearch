public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logstash: Logstash.Interface, Sendable {
        public protocol Interface {
            var pipeline: ElasticElasticsearchContracts4.Logstash.Pipeline { get }
        }
    }
}

extension ElasticElasticsearchContracts4.Logstash: HTTP.Interface {}
