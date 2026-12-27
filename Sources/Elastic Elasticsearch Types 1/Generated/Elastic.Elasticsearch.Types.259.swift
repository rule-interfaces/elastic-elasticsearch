public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisMinHashTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisMinHashTokenFilter.TypeValue
        public var version: String?
        public var bucketCount: Int64?
        public var hashCount: Int64?
        public var hashSetSize: Int64?
        public var withRotation: Bool?

        public init(version: String? = nil, bucketCount: Int64? = nil, hashCount: Int64? = nil, hashSetSize: Int64? = nil, withRotation: Bool? = nil) {
            self.version = version
            self.bucketCount = bucketCount
            self.hashCount = hashCount
            self.hashSetSize = hashSetSize
            self.withRotation = withRotation
            self.type = .minHash
        }

        private init(type: Elastic.Elasticsearch.AnalysisMinHashTokenFilter.TypeValue, version: String?, bucketCount: Int64?, hashCount: Int64?, hashSetSize: Int64?, withRotation: Bool?) {
            self.type = type
            self.version = version
            self.bucketCount = bucketCount
            self.hashCount = hashCount
            self.hashSetSize = hashSetSize
            self.withRotation = withRotation
        }
    }
}

extension Elastic.Elasticsearch.AnalysisMinHashTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisMinHashTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case minHash = "min_hash"
    }
}
