public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsFieldSelection: Hashable, Sendable, JSON.Coded {
        public var isIncluded: Bool
        public var isRequired: Bool
        public var mappingTypes: [String]
        public var name: String
        public var featureType: String?
        public var reason: String?

        public init(isIncluded: Bool, isRequired: Bool, mappingTypes: [String], name: String, featureType: String? = nil, reason: String? = nil) {
            self.isIncluded = isIncluded
            self.isRequired = isRequired
            self.mappingTypes = mappingTypes
            self.name = name
            self.featureType = featureType
            self.reason = reason
        }
    }
}
