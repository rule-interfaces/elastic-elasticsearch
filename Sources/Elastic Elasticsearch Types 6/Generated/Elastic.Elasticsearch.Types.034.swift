public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlAnalysisConfig: Hashable, Sendable, JSON.Coded {
        public var detectors: [Elastic.Elasticsearch.MlDetector]
        public var bucketSpan: Elastic.Elasticsearch.Duration?
        public var categorizationAnalyzer: Elastic.Elasticsearch.MlCategorizationAnalyzer?
        public var categorizationFieldName: String?
        public var categorizationFilters: [String]?
        public var influencers: [String]?
        public var latency: Elastic.Elasticsearch.Duration?
        public var modelPruneWindow: Elastic.Elasticsearch.Duration?
        public var multivariateByFields: Bool?
        public var perPartitionCategorization: Elastic.Elasticsearch.MlPerPartitionCategorization?
        public var summaryCountFieldName: String?

        public init(
            detectors: [Elastic.Elasticsearch.MlDetector],
            bucketSpan: Elastic.Elasticsearch.Duration? = nil,
            categorizationAnalyzer: Elastic.Elasticsearch.MlCategorizationAnalyzer? = nil,
            categorizationFieldName: String? = nil,
            categorizationFilters: [String]? = nil,
            influencers: [String]? = nil,
            latency: Elastic.Elasticsearch.Duration? = nil,
            modelPruneWindow: Elastic.Elasticsearch.Duration? = nil,
            multivariateByFields: Bool? = nil,
            perPartitionCategorization: Elastic.Elasticsearch.MlPerPartitionCategorization? = nil,
            summaryCountFieldName: String? = nil
        ) {
            self.detectors = detectors
            self.bucketSpan = bucketSpan
            self.categorizationAnalyzer = categorizationAnalyzer
            self.categorizationFieldName = categorizationFieldName
            self.categorizationFilters = categorizationFilters
            self.influencers = influencers
            self.latency = latency
            self.modelPruneWindow = modelPruneWindow
            self.multivariateByFields = multivariateByFields
            self.perPartitionCategorization = perPartitionCategorization
            self.summaryCountFieldName = summaryCountFieldName
        }
    }
}
