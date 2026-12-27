public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageDataStreamLifecycleEffectiveRetentionStats: Hashable, Sendable, JSON.Coded {
        public var retainedDataStreams: Int64
        public var minimumMillis: Int64?
        public var maximumMillis: Int64?
        public var averageMillis: Double?

        public init(retainedDataStreams: Int64, minimumMillis: Int64? = nil, maximumMillis: Int64? = nil, averageMillis: Double? = nil) {
            self.retainedDataStreams = retainedDataStreams
            self.minimumMillis = minimumMillis
            self.maximumMillis = maximumMillis
            self.averageMillis = averageMillis
        }
    }
}
