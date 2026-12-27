public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ilm: Ilm.Interface, Sendable {
        public protocol Interface {
            var policy: ElasticElasticsearchContracts2.Ilm.Policy { get }
            var explain: ElasticElasticsearchContracts2.Ilm.Explain { get }
            var status: ElasticElasticsearchContracts2.Ilm.Status { get }
            var migrateToDataTiers: ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers { get }
            var move: ElasticElasticsearchContracts2.Ilm.Move { get }
            var remove: ElasticElasticsearchContracts2.Ilm.Remove { get }
            var retry: ElasticElasticsearchContracts2.Ilm.Retry { get }
            var start: ElasticElasticsearchContracts2.Ilm.Start { get }
            var stop: ElasticElasticsearchContracts2.Ilm.Stop { get }
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm: HTTP.Interface {}
