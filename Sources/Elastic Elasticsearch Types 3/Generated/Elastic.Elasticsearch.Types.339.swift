public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoIngest: Hashable, Sendable, JSON.Coded {
        public var processors: [Elastic.Elasticsearch.NodesInfoNodeInfoIngestProcessor]

        public init(processors: [Elastic.Elasticsearch.NodesInfoNodeInfoIngestProcessor]) {
            self.processors = processors
        }
    }
}
