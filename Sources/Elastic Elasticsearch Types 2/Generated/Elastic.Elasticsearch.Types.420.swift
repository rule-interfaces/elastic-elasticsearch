public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchLearningToRankRescoreProfileBreakdown: Hashable, Sendable, JSON.Coded {
        public var buildFeatureExtractors: Int64
        public var buildFeatureExtractorsCount: Int64
        public var featureExtraction: Int64
        public var featureExtractionCount: Int64
        public var inference: Int64
        public var inferenceCount: Int64

        public init(buildFeatureExtractors: Int64, buildFeatureExtractorsCount: Int64, featureExtraction: Int64, featureExtractionCount: Int64, inference: Int64, inferenceCount: Int64) {
            self.buildFeatureExtractors = buildFeatureExtractors
            self.buildFeatureExtractorsCount = buildFeatureExtractorsCount
            self.featureExtraction = featureExtraction
            self.featureExtractionCount = featureExtractionCount
            self.inference = inference
            self.inferenceCount = inferenceCount
        }
    }
}
