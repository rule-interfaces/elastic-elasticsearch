public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTotalFeatureImportance: Hashable, Sendable, JSON.Coded {
        public var featureName: String
        public var importance: [Elastic.Elasticsearch.MlTotalFeatureImportanceStatistics]
        public var classes: [Elastic.Elasticsearch.MlTotalFeatureImportanceClass]

        public init(featureName: String, importance: [Elastic.Elasticsearch.MlTotalFeatureImportanceStatistics], classes: [Elastic.Elasticsearch.MlTotalFeatureImportanceClass]) {
            self.featureName = featureName
            self.importance = importance
            self.classes = classes
        }
    }
}
