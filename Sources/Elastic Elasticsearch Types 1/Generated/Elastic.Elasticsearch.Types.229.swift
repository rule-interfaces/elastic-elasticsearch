public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKuromojiIterationMarkCharFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKuromojiIterationMarkCharFilter.TypeValue
        public var normalizeKana: Bool
        public var normalizeKanji: Bool
        public var version: String?

        public init(normalizeKana: Bool, normalizeKanji: Bool, version: String? = nil) {
            self.normalizeKana = normalizeKana
            self.normalizeKanji = normalizeKanji
            self.version = version
            self.type = .kuromojiIterationMark
        }

        private init(type: Elastic.Elasticsearch.AnalysisKuromojiIterationMarkCharFilter.TypeValue, normalizeKana: Bool, normalizeKanji: Bool, version: String?) {
            self.type = type
            self.normalizeKana = normalizeKana
            self.normalizeKanji = normalizeKanji
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKuromojiIterationMarkCharFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKuromojiIterationMarkCharFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kuromojiIterationMark = "kuromoji_iteration_mark"
    }
}
