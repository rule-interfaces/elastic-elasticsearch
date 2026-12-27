public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsSimilarityBm25: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.IndicesSettingsSimilarityBm25.TypeValue
        public var b: Double?
        public var discountOverlaps: Bool?
        public var k1: Double?

        public init(b: Double? = nil, discountOverlaps: Bool? = nil, k1: Double? = nil) {
            self.b = b
            self.discountOverlaps = discountOverlaps
            self.k1 = k1
            self.type = .bm25
        }

        private init(type: Elastic.Elasticsearch.IndicesSettingsSimilarityBm25.TypeValue, b: Double?, discountOverlaps: Bool?, k1: Double?) {
            self.type = type
            self.b = b
            self.discountOverlaps = discountOverlaps
            self.k1 = k1
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityBm25.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityBm25 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bm25 = "BM25"
    }
}
