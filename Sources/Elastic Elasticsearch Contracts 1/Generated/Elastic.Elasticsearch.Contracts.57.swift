public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cluster: Cluster.Interface, Sendable {
        public protocol Interface {
            var allocation: ElasticElasticsearchContracts1.Cluster.Allocation { get }
            var votingConfigExclusions: ElasticElasticsearchContracts1.Cluster.VotingConfigExclusions { get }
            var settings: ElasticElasticsearchContracts1.Cluster.Settings { get }
            var health: ElasticElasticsearchContracts1.Cluster.Health { get }
            var pendingTasks: ElasticElasticsearchContracts1.Cluster.PendingTasks { get }
            var reroute: ElasticElasticsearchContracts1.Cluster.Reroute { get }
            var state: ElasticElasticsearchContracts1.Cluster.State { get }
            var stats: ElasticElasticsearchContracts1.Cluster.Stats { get }
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster: HTTP.Interface {}
