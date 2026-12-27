public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlAnalysisConfigRead: Hashable, Sendable, JSON.Coded {
        public var bucketSpan: Elastic.Elasticsearch.Duration
        public var detectors: [Elastic.Elasticsearch.MlDetectorRead]
        public var influencers: [String]
        public var categorizationAnalyzer: Elastic.Elasticsearch.MlCategorizationAnalyzer?
        public var categorizationFieldName: String?
        public var categorizationFilters: [String]?
        public var latency: Elastic.Elasticsearch.Duration?
        public var modelPruneWindow: Elastic.Elasticsearch.Duration?
        public var multivariateByFields: Bool?
        public var perPartitionCategorization: Elastic.Elasticsearch.MlPerPartitionCategorization?
        public var summaryCountFieldName: String?

        public init(
            bucketSpan: Elastic.Elasticsearch.Duration,
            detectors: [Elastic.Elasticsearch.MlDetectorRead],
            influencers: [String],
            categorizationAnalyzer: Elastic.Elasticsearch.MlCategorizationAnalyzer? = nil,
            categorizationFieldName: String? = nil,
            categorizationFilters: [String]? = nil,
            latency: Elastic.Elasticsearch.Duration? = nil,
            modelPruneWindow: Elastic.Elasticsearch.Duration? = nil,
            multivariateByFields: Bool? = nil,
            perPartitionCategorization: Elastic.Elasticsearch.MlPerPartitionCategorization? = nil,
            summaryCountFieldName: String? = nil
        ) {
            self.bucketSpan = bucketSpan
            self.detectors = detectors
            self.influencers = influencers
            self.categorizationAnalyzer = categorizationAnalyzer
            self.categorizationFieldName = categorizationFieldName
            self.categorizationFilters = categorizationFilters
            self.latency = latency
            self.modelPruneWindow = modelPruneWindow
            self.multivariateByFields = multivariateByFields
            self.perPartitionCategorization = perPartitionCategorization
            self.summaryCountFieldName = summaryCountFieldName
        }
    }
}
