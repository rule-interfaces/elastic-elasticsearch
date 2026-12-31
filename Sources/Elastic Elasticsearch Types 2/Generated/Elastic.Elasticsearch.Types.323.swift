public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageDataStreamLifecycleGlobalRetentionStats: Hashable, Sendable, JSON.Coded {
        public var defined: Bool
        public var affectedDataStreams: Int64?
        public var retentionMillis: Int64?

        public init(defined: Bool, affectedDataStreams: Int64? = nil, retentionMillis: Int64? = nil) {
            self.defined = defined
            self.affectedDataStreams = affectedDataStreams
            self.retentionMillis = retentionMillis
        }
    }
}
