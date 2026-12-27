public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesPool: Hashable, Sendable, JSON.Coded {
        public var used: String?
        public var usedInBytes: Int64?
        public var max: String?
        public var maxInBytes: Int64?
        public var peakUsed: String?
        public var peakUsedInBytes: Int64?
        public var peakMax: String?
        public var peakMaxInBytes: Int64?

        public init(
            used: String? = nil,
            usedInBytes: Int64? = nil,
            max: String? = nil,
            maxInBytes: Int64? = nil,
            peakUsed: String? = nil,
            peakUsedInBytes: Int64? = nil,
            peakMax: String? = nil,
            peakMaxInBytes: Int64? = nil
        ) {
            self.used = used
            self.usedInBytes = usedInBytes
            self.max = max
            self.maxInBytes = maxInBytes
            self.peakUsed = peakUsed
            self.peakUsedInBytes = peakUsedInBytes
            self.peakMax = peakMax
            self.peakMaxInBytes = peakMaxInBytes
        }
    }
}
