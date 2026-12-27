public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlAdaptiveAllocationsSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var minNumberOfAllocations: Int64?
        public var maxNumberOfAllocations: Int64?

        public init(enabled: Bool, minNumberOfAllocations: Int64? = nil, maxNumberOfAllocations: Int64? = nil) {
            self.enabled = enabled
            self.minNumberOfAllocations = minNumberOfAllocations
            self.maxNumberOfAllocations = maxNumberOfAllocations
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelPrefixStrings: Hashable, Sendable, JSON.Coded {
        public var ingest: String?
        public var search: String?

        public init(ingest: String? = nil, search: String? = nil) {
            self.ingest = ingest
            self.search = search
        }
    }
}
