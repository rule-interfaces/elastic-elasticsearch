public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesIngest: Hashable, Sendable, JSON.Coded {
        public var pipelines: [String: Elastic.Elasticsearch.NodesIngestStats]?
        public var total: Elastic.Elasticsearch.NodesIngestTotal?

        public init(pipelines: [String: Elastic.Elasticsearch.NodesIngestStats]? = nil, total: Elastic.Elasticsearch.NodesIngestTotal? = nil) {
            self.pipelines = pipelines
            self.total = total
        }
    }
}
