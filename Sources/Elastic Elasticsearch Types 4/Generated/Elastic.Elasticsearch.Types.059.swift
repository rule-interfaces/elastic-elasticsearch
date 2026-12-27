public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestSimulateDocumentResult: Hashable, Sendable, JSON.Coded {
        public var doc: Elastic.Elasticsearch.IngestDocumentSimulation?
        public var error: Elastic.Elasticsearch.ErrorCause?
        public var processorResults: [Elastic.Elasticsearch.IngestPipelineProcessorResult]?

        public init(
            doc: Elastic.Elasticsearch.IngestDocumentSimulation? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil,
            processorResults: [Elastic.Elasticsearch.IngestPipelineProcessorResult]? = nil
        ) {
            self.doc = doc
            self.error = error
            self.processorResults = processorResults
        }
    }
}
