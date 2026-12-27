public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTotalFeatureImportanceClass: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var importance: [Elastic.Elasticsearch.MlTotalFeatureImportanceStatistics]

        public init(className: String, importance: [Elastic.Elasticsearch.MlTotalFeatureImportanceStatistics]) {
            self.className = className
            self.importance = importance
        }
    }
}
