import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestIngest: Hashable, Sendable, JSON.Coded {
        public var timestamp: Elastic.Elasticsearch.DateTime
        @Named("_redact")
        public var redact: Elastic.Elasticsearch.IngestRedact?
        public var pipeline: String?

        public init(timestamp: Elastic.Elasticsearch.DateTime, redact: Elastic.Elasticsearch.IngestRedact? = nil, pipeline: String? = nil) {
            self.timestamp = timestamp
            self.redact = redact
            self.pipeline = pipeline
        }
    }
}
