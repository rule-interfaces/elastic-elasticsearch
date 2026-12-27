public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDetectorUpdate: Hashable, Sendable, JSON.Coded {
        public var detectorIndex: Int64
        public var description: String?
        public var customRules: [Elastic.Elasticsearch.MlDetectionRule]?

        public init(detectorIndex: Int64, description: String? = nil, customRules: [Elastic.Elasticsearch.MlDetectionRule]? = nil) {
            self.detectorIndex = detectorIndex
            self.description = description
            self.customRules = customRules
        }
    }
}
