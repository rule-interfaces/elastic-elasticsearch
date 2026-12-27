public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexingPressure: Hashable, Sendable, JSON.Coded {
        public var memory: Elastic.Elasticsearch.IndicesIndexingPressureMemory

        public init(memory: Elastic.Elasticsearch.IndicesIndexingPressureMemory) {
            self.memory = memory
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStorage: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.IndicesStorageType?
        public var allowMmap: Bool?
        public var statsRefreshInterval: Elastic.Elasticsearch.Duration?

        public init(type: Elastic.Elasticsearch.IndicesStorageType? = nil, allowMmap: Bool? = nil, statsRefreshInterval: Elastic.Elasticsearch.Duration? = nil) {
            self.type = type
            self.allowMmap = allowMmap
            self.statsRefreshInterval = statsRefreshInterval
        }
    }
}
