public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Lifecycle.Stats.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts3.Lifecycle.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Lifecycle.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_lifecycle/stats"
    }
}

extension ElasticElasticsearchContracts3.Lifecycle.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Lifecycle.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var dataStreamCount: Int64
        public var dataStreams: [Elastic.Elasticsearch.IndicesGetDataLifecycleStatsDataStreamStats]
        public var lastRunDurationInMillis: Int64?
        public var timeBetweenStartsInMillis: Int64?

        public init(
            dataStreamCount: Int64,
            dataStreams: [Elastic.Elasticsearch.IndicesGetDataLifecycleStatsDataStreamStats],
            lastRunDurationInMillis: Int64? = nil,
            timeBetweenStartsInMillis: Int64? = nil
        ) {
            self.dataStreamCount = dataStreamCount
            self.dataStreams = dataStreams
            self.lastRunDurationInMillis = lastRunDurationInMillis
            self.timeBetweenStartsInMillis = timeBetweenStartsInMillis
        }
    }
}
