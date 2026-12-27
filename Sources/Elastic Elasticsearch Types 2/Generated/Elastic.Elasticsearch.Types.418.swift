public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAggregationProfileDelegateDebugFilter: Hashable, Sendable, JSON.Coded {
        public var resultsFromMetadata: Int64?
        public var query: String?
        public var specializedFor: String?
        public var segmentsCountedInConstantTime: Int64?

        public init(resultsFromMetadata: Int64? = nil, query: String? = nil, specializedFor: String? = nil, segmentsCountedInConstantTime: Int64? = nil) {
            self.resultsFromMetadata = resultsFromMetadata
            self.query = query
            self.specializedFor = specializedFor
            self.segmentsCountedInConstantTime = segmentsCountedInConstantTime
        }
    }
}
