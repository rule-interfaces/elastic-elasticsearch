public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisLimitTokenCountTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisLimitTokenCountTokenFilter.TypeValue
        public var version: String?
        public var consumeAllTokens: Bool?
        public var maxTokenCount: Elastic.Elasticsearch.Stringifiedinteger?

        public init(version: String? = nil, consumeAllTokens: Bool? = nil, maxTokenCount: Elastic.Elasticsearch.Stringifiedinteger? = nil) {
            self.version = version
            self.consumeAllTokens = consumeAllTokens
            self.maxTokenCount = maxTokenCount
            self.type = .limit
        }

        private init(type: Elastic.Elasticsearch.AnalysisLimitTokenCountTokenFilter.TypeValue, version: String?, consumeAllTokens: Bool?, maxTokenCount: Elastic.Elasticsearch.Stringifiedinteger?) {
            self.type = type
            self.version = version
            self.consumeAllTokens = consumeAllTokens
            self.maxTokenCount = maxTokenCount
        }
    }
}

extension Elastic.Elasticsearch.AnalysisLimitTokenCountTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisLimitTokenCountTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case limit
    }
}
