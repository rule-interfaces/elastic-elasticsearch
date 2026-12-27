public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slm: Slm.Interface, Sendable {
        public protocol Interface {
            var policy: ElasticElasticsearchContracts7.Slm.Policy { get }
            var executeRetention: ElasticElasticsearchContracts7.Slm.ExecuteRetention { get }
            var stats: ElasticElasticsearchContracts7.Slm.Stats { get }
            var status: ElasticElasticsearchContracts7.Slm.Status { get }
            var start: ElasticElasticsearchContracts7.Slm.Start { get }
            var stop: ElasticElasticsearchContracts7.Slm.Stop { get }
        }
    }
}

extension ElasticElasticsearchContracts7.Slm: HTTP.Interface {}
