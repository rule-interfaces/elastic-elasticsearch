public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsSimilarityLmd: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.IndicesSettingsSimilarityLmd.TypeValue
        public var mu: Double?

        public init(mu: Double? = nil) {
            self.mu = mu
            self.type = .lmDirichlet
        }

        private init(type: Elastic.Elasticsearch.IndicesSettingsSimilarityLmd.TypeValue, mu: Double?) {
            self.type = type
            self.mu = mu
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityLmd.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityLmd {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lmDirichlet = "LMDirichlet"
    }
}
