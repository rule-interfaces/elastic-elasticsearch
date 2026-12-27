public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.Reply.Get
            func get(nodeId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.Reply.GetNodeId
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_searchable_snapshots/cache/stats"
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.GetNodeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_searchable_snapshots"
        \.nodeId
        "cache/stats"
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.SearchableSnapshotsCacheStatsNode]

        public init(nodes: [String: Elastic.Elasticsearch.SearchableSnapshotsCacheStatsNode]) {
            self.nodes = nodes
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetNodeId: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.SearchableSnapshotsCacheStatsNode]

        public init(nodes: [String: Elastic.Elasticsearch.SearchableSnapshotsCacheStatsNode]) {
            self.nodes = nodes
        }
    }
}
