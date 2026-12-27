public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMlInferenceIngestProcessor: Hashable, Sendable, JSON.Coded {
        public var numDocsProcessed: Elastic.Elasticsearch.XpackUsageMlInferenceIngestProcessorCount
        public var pipelines: Elastic.Elasticsearch.XpackUsageMlCounter
        public var numFailures: Elastic.Elasticsearch.XpackUsageMlInferenceIngestProcessorCount
        public var timeMs: Elastic.Elasticsearch.XpackUsageMlInferenceIngestProcessorCount

        public init(
            numDocsProcessed: Elastic.Elasticsearch.XpackUsageMlInferenceIngestProcessorCount,
            pipelines: Elastic.Elasticsearch.XpackUsageMlCounter,
            numFailures: Elastic.Elasticsearch.XpackUsageMlInferenceIngestProcessorCount,
            timeMs: Elastic.Elasticsearch.XpackUsageMlInferenceIngestProcessorCount
        ) {
            self.numDocsProcessed = numDocsProcessed
            self.pipelines = pipelines
            self.numFailures = numFailures
            self.timeMs = timeMs
        }
    }
}
