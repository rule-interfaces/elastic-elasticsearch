public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalysisFeatureProcessorOneHotEncoding: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var hotMap: String

        public init(field: String, hotMap: String) {
            self.field = field
            self.hotMap = hotMap
        }
    }
}
