public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cat: Cat.Interface, Sendable {
        public protocol Interface {
            var aliases: ElasticElasticsearchContracts1.Cat.Aliases { get }
            var allocation: ElasticElasticsearchContracts1.Cat.Allocation { get }
            var circuitBreaker: ElasticElasticsearchContracts1.Cat.CircuitBreaker { get }
            var componentTemplates: ElasticElasticsearchContracts1.Cat.ComponentTemplates { get }
            var count: ElasticElasticsearchContracts1.Cat.Count { get }
            var fielddata: ElasticElasticsearchContracts1.Cat.Fielddata { get }
            var health: ElasticElasticsearchContracts1.Cat.Health { get }
            var indices: ElasticElasticsearchContracts1.Cat.Indices { get }
            var master: ElasticElasticsearchContracts1.Cat.Master { get }
            var ml: ElasticElasticsearchContracts1.Cat.Ml { get }
            var nodeattrs: ElasticElasticsearchContracts1.Cat.Nodeattrs { get }
            var nodes: ElasticElasticsearchContracts1.Cat.Nodes { get }
            var pendingTasks: ElasticElasticsearchContracts1.Cat.PendingTasks { get }
            var plugins: ElasticElasticsearchContracts1.Cat.Plugins { get }
            var recovery: ElasticElasticsearchContracts1.Cat.Recovery { get }
            var repositories: ElasticElasticsearchContracts1.Cat.Repositories { get }
            var segments: ElasticElasticsearchContracts1.Cat.Segments { get }
            var shards: ElasticElasticsearchContracts1.Cat.Shards { get }
            var snapshots: ElasticElasticsearchContracts1.Cat.Snapshots { get }
            var tasks: ElasticElasticsearchContracts1.Cat.Tasks { get }
            var templates: ElasticElasticsearchContracts1.Cat.Templates { get }
            var threadPool: ElasticElasticsearchContracts1.Cat.ThreadPool { get }
            var transforms: ElasticElasticsearchContracts1.Cat.Transforms { get }
            func get() async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts1.Cat: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat"
    }
}
