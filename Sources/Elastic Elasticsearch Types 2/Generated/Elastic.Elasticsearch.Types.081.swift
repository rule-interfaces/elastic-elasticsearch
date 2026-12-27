public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformLatest: Hashable, Sendable, JSON.Coded {
        public var sort: String
        public var uniqueKey: [String]

        public init(sort: String, uniqueKey: [String]) {
            self.sort = sort
            self.uniqueKey = uniqueKey
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherSimulatedActions: Hashable, Sendable, JSON.Coded {
        public var actions: [String]
        public var all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherSimulatedActions>
        public var useAll: Bool

        public init(actions: [String], all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherSimulatedActions>, useAll: Bool) {
            self.actions = actions
            self.all = all
            self.useAll = useAll
        }
    }
}
