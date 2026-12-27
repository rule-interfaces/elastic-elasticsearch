public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum AnalysisCharFilterDefinition: Hashable, Sendable, JSON.Coded {
        indirect case analysisHtmlStripCharFilter(Elastic.Elasticsearch.AnalysisHtmlStripCharFilter)
        indirect case analysisMappingCharFilter(Elastic.Elasticsearch.AnalysisMappingCharFilter)
        indirect case analysisPatternReplaceCharFilter(Elastic.Elasticsearch.AnalysisPatternReplaceCharFilter)
        indirect case analysisIcuNormalizationCharFilter(Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter)
        indirect case analysisKuromojiIterationMarkCharFilter(Elastic.Elasticsearch.AnalysisKuromojiIterationMarkCharFilter)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisCharFilterDefinition {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("kuromoji_iteration_mark") {
                    return .analysisKuromojiIterationMarkCharFilter(try Elastic.Elasticsearch.AnalysisKuromojiIterationMarkCharFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("pattern_replace") {
                    return .analysisPatternReplaceCharFilter(try Elastic.Elasticsearch.AnalysisPatternReplaceCharFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("html_strip") { return .analysisHtmlStripCharFilter(try Elastic.Elasticsearch.AnalysisHtmlStripCharFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mapping") { return .analysisMappingCharFilter(try Elastic.Elasticsearch.AnalysisMappingCharFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("icu_normalizer") {
                    return .analysisIcuNormalizationCharFilter(try Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .analysisHtmlStripCharFilter(let value): try Elastic.Elasticsearch.AnalysisHtmlStripCharFilter.coder.json(value)
                case .analysisMappingCharFilter(let value): try Elastic.Elasticsearch.AnalysisMappingCharFilter.coder.json(value)
                case .analysisPatternReplaceCharFilter(let value): try Elastic.Elasticsearch.AnalysisPatternReplaceCharFilter.coder.json(value)
                case .analysisIcuNormalizationCharFilter(let value): try Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.coder.json(value)
                case .analysisKuromojiIterationMarkCharFilter(let value): try Elastic.Elasticsearch.AnalysisKuromojiIterationMarkCharFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
