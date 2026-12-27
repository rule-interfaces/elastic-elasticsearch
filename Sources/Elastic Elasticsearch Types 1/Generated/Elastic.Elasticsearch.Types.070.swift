public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesMigrateReindexSourceIndex: Hashable, Sendable, JSON.Coded {
        public var index: String

        public init(index: String) {
            self.index = index
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetDataLifecycleGlobalRetention: Hashable, Sendable, JSON.Coded {
        public var maxRetention: String?
        public var defaultRetention: String?

        public init(maxRetention: String? = nil, defaultRetention: String? = nil) {
            self.maxRetention = maxRetention
            self.defaultRetention = defaultRetention
        }
    }
}
