public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnrichStatsExecutingPolicy: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var task: Elastic.Elasticsearch.TasksTaskInfo

        public init(name: String, task: Elastic.Elasticsearch.TasksTaskInfo) {
            self.name = name
            self.task = task
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EqlEqlSearchResponseBase: Hashable, Sendable, JSON.Coded {
        public var hits: Elastic.Elasticsearch.EqlEqlHits
        public var id: String?
        public var isPartial: Bool?
        public var isRunning: Bool?
        public var took: Int64?
        public var timedOut: Bool?
        public var shardFailures: [Elastic.Elasticsearch.ShardFailure]?

        public init(
            hits: Elastic.Elasticsearch.EqlEqlHits,
            id: String? = nil,
            isPartial: Bool? = nil,
            isRunning: Bool? = nil,
            took: Int64? = nil,
            timedOut: Bool? = nil,
            shardFailures: [Elastic.Elasticsearch.ShardFailure]? = nil
        ) {
            self.hits = hits
            self.id = id
            self.isPartial = isPartial
            self.isRunning = isRunning
            self.took = took
            self.timedOut = timedOut
            self.shardFailures = shardFailures
        }
    }
}
