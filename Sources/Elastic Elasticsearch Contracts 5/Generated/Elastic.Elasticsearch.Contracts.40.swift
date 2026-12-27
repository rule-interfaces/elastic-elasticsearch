public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts5.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memory: Memory.Interface, Sendable {
        public protocol Interface {
            var stats: ElasticElasticsearchContracts5.Ml.Memory.Stats { get }
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Memory: HTTP.Interface {}
