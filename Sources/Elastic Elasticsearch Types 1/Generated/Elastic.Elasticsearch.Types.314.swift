import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexRoutingAllocationInitialRecovery: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
