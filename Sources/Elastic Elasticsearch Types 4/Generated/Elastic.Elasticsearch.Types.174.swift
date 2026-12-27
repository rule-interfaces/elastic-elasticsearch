public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum AnalysisTokenizerDefinition: Hashable, Sendable, JSON.Coded {
        indirect case analysisCharGroupTokenizer(Elastic.Elasticsearch.AnalysisCharGroupTokenizer)
        indirect case analysisClassicTokenizer(Elastic.Elasticsearch.AnalysisClassicTokenizer)
        indirect case analysisEdgeNGramTokenizer(Elastic.Elasticsearch.AnalysisEdgeNGramTokenizer)
        indirect case analysisKeywordTokenizer(Elastic.Elasticsearch.AnalysisKeywordTokenizer)
        indirect case analysisLetterTokenizer(Elastic.Elasticsearch.AnalysisLetterTokenizer)
        indirect case analysisLowercaseTokenizer(Elastic.Elasticsearch.AnalysisLowercaseTokenizer)
        indirect case analysisNGramTokenizer(Elastic.Elasticsearch.AnalysisNGramTokenizer)
        indirect case analysisPathHierarchyTokenizer(Elastic.Elasticsearch.AnalysisPathHierarchyTokenizer)
        indirect case analysisPatternTokenizer(Elastic.Elasticsearch.AnalysisPatternTokenizer)
        indirect case analysisSimplePatternTokenizer(Elastic.Elasticsearch.AnalysisSimplePatternTokenizer)
        indirect case analysisSimplePatternSplitTokenizer(Elastic.Elasticsearch.AnalysisSimplePatternSplitTokenizer)
        indirect case analysisStandardTokenizer(Elastic.Elasticsearch.AnalysisStandardTokenizer)
        indirect case analysisThaiTokenizer(Elastic.Elasticsearch.AnalysisThaiTokenizer)
        indirect case analysisUaxEmailUrlTokenizer(Elastic.Elasticsearch.AnalysisUaxEmailUrlTokenizer)
        indirect case analysisWhitespaceTokenizer(Elastic.Elasticsearch.AnalysisWhitespaceTokenizer)
        indirect case analysisIcuTokenizer(Elastic.Elasticsearch.AnalysisIcuTokenizer)
        indirect case analysisKuromojiTokenizer(Elastic.Elasticsearch.AnalysisKuromojiTokenizer)
        indirect case analysisNoriTokenizer(Elastic.Elasticsearch.AnalysisNoriTokenizer)
        indirect case analysisSmartcnTokenizer(Elastic.Elasticsearch.AnalysisSmartcnTokenizer)
        indirect case analysisSmartcnSentenceTokenizer(Elastic.Elasticsearch.AnalysisSmartcnSentenceTokenizer)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisTokenizerDefinition {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("char_group") { return .analysisCharGroupTokenizer(try Elastic.Elasticsearch.AnalysisCharGroupTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("icu_tokenizer") { return .analysisIcuTokenizer(try Elastic.Elasticsearch.AnalysisIcuTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kuromoji_tokenizer") { return .analysisKuromojiTokenizer(try Elastic.Elasticsearch.AnalysisKuromojiTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("classic") { return .analysisClassicTokenizer(try Elastic.Elasticsearch.AnalysisClassicTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("edge_ngram") { return .analysisEdgeNGramTokenizer(try Elastic.Elasticsearch.AnalysisEdgeNGramTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("keyword") { return .analysisKeywordTokenizer(try Elastic.Elasticsearch.AnalysisKeywordTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("letter") { return .analysisLetterTokenizer(try Elastic.Elasticsearch.AnalysisLetterTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("lowercase") { return .analysisLowercaseTokenizer(try Elastic.Elasticsearch.AnalysisLowercaseTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ngram") { return .analysisNGramTokenizer(try Elastic.Elasticsearch.AnalysisNGramTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("path_hierarchy") {
                    return .analysisPathHierarchyTokenizer(try Elastic.Elasticsearch.AnalysisPathHierarchyTokenizer.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("pattern") { return .analysisPatternTokenizer(try Elastic.Elasticsearch.AnalysisPatternTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("simple_pattern") {
                    return .analysisSimplePatternTokenizer(try Elastic.Elasticsearch.AnalysisSimplePatternTokenizer.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("simple_pattern_split") {
                    return .analysisSimplePatternSplitTokenizer(try Elastic.Elasticsearch.AnalysisSimplePatternSplitTokenizer.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("standard") { return .analysisStandardTokenizer(try Elastic.Elasticsearch.AnalysisStandardTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("thai") { return .analysisThaiTokenizer(try Elastic.Elasticsearch.AnalysisThaiTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("uax_url_email") { return .analysisUaxEmailUrlTokenizer(try Elastic.Elasticsearch.AnalysisUaxEmailUrlTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("whitespace") { return .analysisWhitespaceTokenizer(try Elastic.Elasticsearch.AnalysisWhitespaceTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("nori_tokenizer") { return .analysisNoriTokenizer(try Elastic.Elasticsearch.AnalysisNoriTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("smartcn_tokenizer") { return .analysisSmartcnTokenizer(try Elastic.Elasticsearch.AnalysisSmartcnTokenizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("smartcn_sentence") {
                    return .analysisSmartcnSentenceTokenizer(try Elastic.Elasticsearch.AnalysisSmartcnSentenceTokenizer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .analysisCharGroupTokenizer(let value): try Elastic.Elasticsearch.AnalysisCharGroupTokenizer.coder.json(value)
                case .analysisClassicTokenizer(let value): try Elastic.Elasticsearch.AnalysisClassicTokenizer.coder.json(value)
                case .analysisEdgeNGramTokenizer(let value): try Elastic.Elasticsearch.AnalysisEdgeNGramTokenizer.coder.json(value)
                case .analysisKeywordTokenizer(let value): try Elastic.Elasticsearch.AnalysisKeywordTokenizer.coder.json(value)
                case .analysisLetterTokenizer(let value): try Elastic.Elasticsearch.AnalysisLetterTokenizer.coder.json(value)
                case .analysisLowercaseTokenizer(let value): try Elastic.Elasticsearch.AnalysisLowercaseTokenizer.coder.json(value)
                case .analysisNGramTokenizer(let value): try Elastic.Elasticsearch.AnalysisNGramTokenizer.coder.json(value)
                case .analysisPathHierarchyTokenizer(let value): try Elastic.Elasticsearch.AnalysisPathHierarchyTokenizer.coder.json(value)
                case .analysisPatternTokenizer(let value): try Elastic.Elasticsearch.AnalysisPatternTokenizer.coder.json(value)
                case .analysisSimplePatternTokenizer(let value): try Elastic.Elasticsearch.AnalysisSimplePatternTokenizer.coder.json(value)
                case .analysisSimplePatternSplitTokenizer(let value): try Elastic.Elasticsearch.AnalysisSimplePatternSplitTokenizer.coder.json(value)
                case .analysisStandardTokenizer(let value): try Elastic.Elasticsearch.AnalysisStandardTokenizer.coder.json(value)
                case .analysisThaiTokenizer(let value): try Elastic.Elasticsearch.AnalysisThaiTokenizer.coder.json(value)
                case .analysisUaxEmailUrlTokenizer(let value): try Elastic.Elasticsearch.AnalysisUaxEmailUrlTokenizer.coder.json(value)
                case .analysisWhitespaceTokenizer(let value): try Elastic.Elasticsearch.AnalysisWhitespaceTokenizer.coder.json(value)
                case .analysisIcuTokenizer(let value): try Elastic.Elasticsearch.AnalysisIcuTokenizer.coder.json(value)
                case .analysisKuromojiTokenizer(let value): try Elastic.Elasticsearch.AnalysisKuromojiTokenizer.coder.json(value)
                case .analysisNoriTokenizer(let value): try Elastic.Elasticsearch.AnalysisNoriTokenizer.coder.json(value)
                case .analysisSmartcnTokenizer(let value): try Elastic.Elasticsearch.AnalysisSmartcnTokenizer.coder.json(value)
                case .analysisSmartcnSentenceTokenizer(let value): try Elastic.Elasticsearch.AnalysisSmartcnSentenceTokenizer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
