public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestPipelineConfig: Hashable, Sendable, JSON.Coded {
        public var processors: [Elastic.Elasticsearch.IngestProcessorContainer]
        public var description: String?
        public var version: Int64?

        public init(processors: [Elastic.Elasticsearch.IngestProcessorContainer], description: String? = nil, version: Int64? = nil) {
            self.processors = processors
            self.description = description
            self.version = version
        }
    }
}
