import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexRoutingAllocationInclude: Hashable, Sendable, JSON.Coded {
        @Named("_tier_preference")
        public var tierPreference: String?
        @Named("_id")
        public var id: String?

        public init(tierPreference: String? = nil, id: String? = nil) {
            self.tierPreference = tierPreference
            self.id = id
        }
    }
}
