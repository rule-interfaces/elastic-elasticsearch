public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKuromojiPartOfSpeechTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKuromojiPartOfSpeechTokenFilter.TypeValue
        public var stoptags: [String]
        public var version: String?

        public init(stoptags: [String], version: String? = nil) {
            self.stoptags = stoptags
            self.version = version
            self.type = .kuromojiPartOfSpeech
        }

        private init(type: Elastic.Elasticsearch.AnalysisKuromojiPartOfSpeechTokenFilter.TypeValue, stoptags: [String], version: String?) {
            self.type = type
            self.stoptags = stoptags
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKuromojiPartOfSpeechTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKuromojiPartOfSpeechTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kuromojiPartOfSpeech = "kuromoji_part_of_speech"
    }
}
