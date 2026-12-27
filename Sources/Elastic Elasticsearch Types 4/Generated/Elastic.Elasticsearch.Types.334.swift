public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesIndexingPressure: Hashable, Sendable, JSON.Coded {
        public var memory: Elastic.Elasticsearch.NodesIndexingPressureMemory?

        public init(memory: Elastic.Elasticsearch.NodesIndexingPressureMemory? = nil) {
            self.memory = memory
        }
    }
}
