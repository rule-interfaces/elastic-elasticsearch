public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisShingleTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisShingleTokenFilter.TypeValue
        public var version: String?
        public var fillerToken: String?
        public var maxShingleSize: Elastic.Elasticsearch.Stringifiedinteger?
        public var minShingleSize: Elastic.Elasticsearch.Stringifiedinteger?
        public var outputUnigrams: Bool?
        public var outputUnigramsIfNoShingles: Bool?
        public var tokenSeparator: String?

        public init(
            version: String? = nil,
            fillerToken: String? = nil,
            maxShingleSize: Elastic.Elasticsearch.Stringifiedinteger? = nil,
            minShingleSize: Elastic.Elasticsearch.Stringifiedinteger? = nil,
            outputUnigrams: Bool? = nil,
            outputUnigramsIfNoShingles: Bool? = nil,
            tokenSeparator: String? = nil
        ) {
            self.version = version
            self.fillerToken = fillerToken
            self.maxShingleSize = maxShingleSize
            self.minShingleSize = minShingleSize
            self.outputUnigrams = outputUnigrams
            self.outputUnigramsIfNoShingles = outputUnigramsIfNoShingles
            self.tokenSeparator = tokenSeparator
            self.type = .shingle
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisShingleTokenFilter.TypeValue,
            version: String?,
            fillerToken: String?,
            maxShingleSize: Elastic.Elasticsearch.Stringifiedinteger?,
            minShingleSize: Elastic.Elasticsearch.Stringifiedinteger?,
            outputUnigrams: Bool?,
            outputUnigramsIfNoShingles: Bool?,
            tokenSeparator: String?
        ) {
            self.type = type
            self.version = version
            self.fillerToken = fillerToken
            self.maxShingleSize = maxShingleSize
            self.minShingleSize = minShingleSize
            self.outputUnigrams = outputUnigrams
            self.outputUnigramsIfNoShingles = outputUnigramsIfNoShingles
            self.tokenSeparator = tokenSeparator
        }
    }
}

extension Elastic.Elasticsearch.AnalysisShingleTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisShingleTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shingle
    }
}
