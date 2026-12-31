public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPreviewDataFrameAnalyticsDataframePreviewConfig: Hashable, Sendable, JSON.Coded {
        public var source: Elastic.Elasticsearch.MlDataframeAnalyticsSource
        public var analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer
        public var modelMemoryLimit: String?
        public var maxNumThreads: Int64?
        public var analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?

        @inline(never)
        public init(
            source: Elastic.Elasticsearch.MlDataframeAnalyticsSource,
            analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer,
            modelMemoryLimit: String? = nil,
            maxNumThreads: Int64? = nil,
            analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil
        ) {
            self.source = source
            self.analysis = analysis
            self.modelMemoryLimit = modelMemoryLimit
            self.maxNumThreads = maxNumThreads
            self.analyzedFields = analyzedFields
        }
    }
}
