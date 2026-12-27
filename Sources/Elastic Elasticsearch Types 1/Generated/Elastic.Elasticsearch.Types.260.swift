public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisNoriPartOfSpeechTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisNoriPartOfSpeechTokenFilter.TypeValue
        public var version: String?
        public var stoptags: [String]?

        public init(version: String? = nil, stoptags: [String]? = nil) {
            self.version = version
            self.stoptags = stoptags
            self.type = .noriPartOfSpeech
        }

        private init(type: Elastic.Elasticsearch.AnalysisNoriPartOfSpeechTokenFilter.TypeValue, version: String?, stoptags: [String]?) {
            self.type = type
            self.version = version
            self.stoptags = stoptags
        }
    }
}

extension Elastic.Elasticsearch.AnalysisNoriPartOfSpeechTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisNoriPartOfSpeechTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noriPartOfSpeech = "nori_part_of_speech"
    }
}
