public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsSimilarityLmj: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.IndicesSettingsSimilarityLmj.TypeValue
        public var lambda: Double?

        public init(lambda: Double? = nil) {
            self.lambda = lambda
            self.type = .lmJelinekMercer
        }

        private init(type: Elastic.Elasticsearch.IndicesSettingsSimilarityLmj.TypeValue, lambda: Double?) {
            self.type = type
            self.lambda = lambda
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityLmj.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityLmj {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lmJelinekMercer = "LMJelinekMercer"
    }
}
