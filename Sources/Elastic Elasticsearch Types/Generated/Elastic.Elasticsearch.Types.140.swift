public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlLearningToRankConfig: Hashable, Sendable, JSON.Coded {
        public var numTopFeatureImportanceValues: Int64
        public var defaultParams: [String: JSON]?
        public var featureExtractors: [[String: Elastic.Elasticsearch.MlFeatureExtractor]]?

        public init(numTopFeatureImportanceValues: Int64, defaultParams: [String: JSON]? = nil, featureExtractors: [[String: Elastic.Elasticsearch.MlFeatureExtractor]]? = nil) {
            self.numTopFeatureImportanceValues = numTopFeatureImportanceValues
            self.defaultParams = defaultParams
            self.featureExtractors = featureExtractors
        }
    }
}
