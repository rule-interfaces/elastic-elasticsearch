public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsDestination: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var resultsField: String?

        public init(index: String, resultsField: String? = nil) {
            self.index = index
            self.resultsField = resultsField
        }
    }
}
