public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlmConfiguration: Hashable, Sendable, JSON.Coded {
        public var ignoreUnavailable: Bool?
        public var indices: Elastic.Elasticsearch.Indices?
        public var includeGlobalState: Bool?
        public var featureStates: [String]?
        public var metadata: [String: JSON]?
        public var partial: Bool?

        public init(
            ignoreUnavailable: Bool? = nil,
            indices: Elastic.Elasticsearch.Indices? = nil,
            includeGlobalState: Bool? = nil,
            featureStates: [String]? = nil,
            metadata: [String: JSON]? = nil,
            partial: Bool? = nil
        ) {
            self.ignoreUnavailable = ignoreUnavailable
            self.indices = indices
            self.includeGlobalState = includeGlobalState
            self.featureStates = featureStates
            self.metadata = metadata
            self.partial = partial
        }
    }
}
