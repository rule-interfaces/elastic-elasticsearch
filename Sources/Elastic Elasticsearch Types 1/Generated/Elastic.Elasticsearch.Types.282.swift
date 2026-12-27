public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKuromojiReadingFormTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKuromojiReadingFormTokenFilter.TypeValue
        public var useRomaji: Bool
        public var version: String?

        public init(useRomaji: Bool, version: String? = nil) {
            self.useRomaji = useRomaji
            self.version = version
            self.type = .kuromojiReadingform
        }

        private init(type: Elastic.Elasticsearch.AnalysisKuromojiReadingFormTokenFilter.TypeValue, useRomaji: Bool, version: String?) {
            self.type = type
            self.useRomaji = useRomaji
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKuromojiReadingFormTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKuromojiReadingFormTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kuromojiReadingform = "kuromoji_readingform"
    }
}
