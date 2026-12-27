public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum AnalysisAnalyzer: Hashable, Sendable, JSON.Coded {
        indirect case analysisCustomAnalyzer(Elastic.Elasticsearch.AnalysisCustomAnalyzer)
        indirect case analysisFingerprintAnalyzer(Elastic.Elasticsearch.AnalysisFingerprintAnalyzer)
        indirect case analysisKeywordAnalyzer(Elastic.Elasticsearch.AnalysisKeywordAnalyzer)
        indirect case analysisNoriAnalyzer(Elastic.Elasticsearch.AnalysisNoriAnalyzer)
        indirect case analysisPatternAnalyzer(Elastic.Elasticsearch.AnalysisPatternAnalyzer)
        indirect case analysisSimpleAnalyzer(Elastic.Elasticsearch.AnalysisSimpleAnalyzer)
        indirect case analysisStandardAnalyzer(Elastic.Elasticsearch.AnalysisStandardAnalyzer)
        indirect case analysisStopAnalyzer(Elastic.Elasticsearch.AnalysisStopAnalyzer)
        indirect case analysisWhitespaceAnalyzer(Elastic.Elasticsearch.AnalysisWhitespaceAnalyzer)
        indirect case analysisIcuAnalyzer(Elastic.Elasticsearch.AnalysisIcuAnalyzer)
        indirect case analysisPolishAnalyzer(Elastic.Elasticsearch.AnalysisPolishAnalyzer)
        indirect case analysisKuromojiAnalyzer(Elastic.Elasticsearch.AnalysisKuromojiAnalyzer)
        indirect case analysisSmartcnAnalyzer(Elastic.Elasticsearch.AnalysisSmartcnAnalyzer)
        indirect case analysisSnowballAnalyzer(Elastic.Elasticsearch.AnalysisSnowballAnalyzer)
        indirect case analysisArabicAnalyzer(Elastic.Elasticsearch.AnalysisArabicAnalyzer)
        indirect case analysisArmenianAnalyzer(Elastic.Elasticsearch.AnalysisArmenianAnalyzer)
        indirect case analysisBasqueAnalyzer(Elastic.Elasticsearch.AnalysisBasqueAnalyzer)
        indirect case analysisBengaliAnalyzer(Elastic.Elasticsearch.AnalysisBengaliAnalyzer)
        indirect case analysisBrazilianAnalyzer(Elastic.Elasticsearch.AnalysisBrazilianAnalyzer)
        indirect case analysisBulgarianAnalyzer(Elastic.Elasticsearch.AnalysisBulgarianAnalyzer)
        indirect case analysisCatalanAnalyzer(Elastic.Elasticsearch.AnalysisCatalanAnalyzer)
        indirect case analysisChineseAnalyzer(Elastic.Elasticsearch.AnalysisChineseAnalyzer)
        indirect case analysisCjkAnalyzer(Elastic.Elasticsearch.AnalysisCjkAnalyzer)
        indirect case analysisCzechAnalyzer(Elastic.Elasticsearch.AnalysisCzechAnalyzer)
        indirect case analysisDanishAnalyzer(Elastic.Elasticsearch.AnalysisDanishAnalyzer)
        indirect case analysisDutchAnalyzer(Elastic.Elasticsearch.AnalysisDutchAnalyzer)
        indirect case analysisEnglishAnalyzer(Elastic.Elasticsearch.AnalysisEnglishAnalyzer)
        indirect case analysisEstonianAnalyzer(Elastic.Elasticsearch.AnalysisEstonianAnalyzer)
        indirect case analysisFinnishAnalyzer(Elastic.Elasticsearch.AnalysisFinnishAnalyzer)
        indirect case analysisFrenchAnalyzer(Elastic.Elasticsearch.AnalysisFrenchAnalyzer)
        indirect case analysisGalicianAnalyzer(Elastic.Elasticsearch.AnalysisGalicianAnalyzer)
        indirect case analysisGermanAnalyzer(Elastic.Elasticsearch.AnalysisGermanAnalyzer)
        indirect case analysisGreekAnalyzer(Elastic.Elasticsearch.AnalysisGreekAnalyzer)
        indirect case analysisHindiAnalyzer(Elastic.Elasticsearch.AnalysisHindiAnalyzer)
        indirect case analysisHungarianAnalyzer(Elastic.Elasticsearch.AnalysisHungarianAnalyzer)
        indirect case analysisIndonesianAnalyzer(Elastic.Elasticsearch.AnalysisIndonesianAnalyzer)
        indirect case analysisIrishAnalyzer(Elastic.Elasticsearch.AnalysisIrishAnalyzer)
        indirect case analysisItalianAnalyzer(Elastic.Elasticsearch.AnalysisItalianAnalyzer)
        indirect case analysisLatvianAnalyzer(Elastic.Elasticsearch.AnalysisLatvianAnalyzer)
        indirect case analysisLithuanianAnalyzer(Elastic.Elasticsearch.AnalysisLithuanianAnalyzer)
        indirect case analysisNorwegianAnalyzer(Elastic.Elasticsearch.AnalysisNorwegianAnalyzer)
        indirect case analysisPersianAnalyzer(Elastic.Elasticsearch.AnalysisPersianAnalyzer)
        indirect case analysisPortugueseAnalyzer(Elastic.Elasticsearch.AnalysisPortugueseAnalyzer)
        indirect case analysisRomanianAnalyzer(Elastic.Elasticsearch.AnalysisRomanianAnalyzer)
        indirect case analysisRussianAnalyzer(Elastic.Elasticsearch.AnalysisRussianAnalyzer)
        indirect case analysisSerbianAnalyzer(Elastic.Elasticsearch.AnalysisSerbianAnalyzer)
        indirect case analysisSoraniAnalyzer(Elastic.Elasticsearch.AnalysisSoraniAnalyzer)
        indirect case analysisSpanishAnalyzer(Elastic.Elasticsearch.AnalysisSpanishAnalyzer)
        indirect case analysisSwedishAnalyzer(Elastic.Elasticsearch.AnalysisSwedishAnalyzer)
        indirect case analysisTurkishAnalyzer(Elastic.Elasticsearch.AnalysisTurkishAnalyzer)
        indirect case analysisThaiAnalyzer(Elastic.Elasticsearch.AnalysisThaiAnalyzer)
        indirect case analysisUkrainianAnalyzer(Elastic.Elasticsearch.AnalysisUkrainianAnalyzer)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisAnalyzer {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("icu_analyzer") { return .analysisIcuAnalyzer(try Elastic.Elasticsearch.AnalysisIcuAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .analysisCustomAnalyzer(try Elastic.Elasticsearch.AnalysisCustomAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("snowball") { return .analysisSnowballAnalyzer(try Elastic.Elasticsearch.AnalysisSnowballAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("fingerprint") { return .analysisFingerprintAnalyzer(try Elastic.Elasticsearch.AnalysisFingerprintAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("keyword") { return .analysisKeywordAnalyzer(try Elastic.Elasticsearch.AnalysisKeywordAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("nori") { return .analysisNoriAnalyzer(try Elastic.Elasticsearch.AnalysisNoriAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("pattern") { return .analysisPatternAnalyzer(try Elastic.Elasticsearch.AnalysisPatternAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("simple") { return .analysisSimpleAnalyzer(try Elastic.Elasticsearch.AnalysisSimpleAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("standard") { return .analysisStandardAnalyzer(try Elastic.Elasticsearch.AnalysisStandardAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("stop") { return .analysisStopAnalyzer(try Elastic.Elasticsearch.AnalysisStopAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("whitespace") { return .analysisWhitespaceAnalyzer(try Elastic.Elasticsearch.AnalysisWhitespaceAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("polish") { return .analysisPolishAnalyzer(try Elastic.Elasticsearch.AnalysisPolishAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kuromoji") { return .analysisKuromojiAnalyzer(try Elastic.Elasticsearch.AnalysisKuromojiAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("smartcn") { return .analysisSmartcnAnalyzer(try Elastic.Elasticsearch.AnalysisSmartcnAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("arabic") { return .analysisArabicAnalyzer(try Elastic.Elasticsearch.AnalysisArabicAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("armenian") { return .analysisArmenianAnalyzer(try Elastic.Elasticsearch.AnalysisArmenianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("basque") { return .analysisBasqueAnalyzer(try Elastic.Elasticsearch.AnalysisBasqueAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bengali") { return .analysisBengaliAnalyzer(try Elastic.Elasticsearch.AnalysisBengaliAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("brazilian") { return .analysisBrazilianAnalyzer(try Elastic.Elasticsearch.AnalysisBrazilianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bulgarian") { return .analysisBulgarianAnalyzer(try Elastic.Elasticsearch.AnalysisBulgarianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("catalan") { return .analysisCatalanAnalyzer(try Elastic.Elasticsearch.AnalysisCatalanAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("chinese") { return .analysisChineseAnalyzer(try Elastic.Elasticsearch.AnalysisChineseAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cjk") { return .analysisCjkAnalyzer(try Elastic.Elasticsearch.AnalysisCjkAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("czech") { return .analysisCzechAnalyzer(try Elastic.Elasticsearch.AnalysisCzechAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("danish") { return .analysisDanishAnalyzer(try Elastic.Elasticsearch.AnalysisDanishAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dutch") { return .analysisDutchAnalyzer(try Elastic.Elasticsearch.AnalysisDutchAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("english") { return .analysisEnglishAnalyzer(try Elastic.Elasticsearch.AnalysisEnglishAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("estonian") { return .analysisEstonianAnalyzer(try Elastic.Elasticsearch.AnalysisEstonianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("finnish") { return .analysisFinnishAnalyzer(try Elastic.Elasticsearch.AnalysisFinnishAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("french") { return .analysisFrenchAnalyzer(try Elastic.Elasticsearch.AnalysisFrenchAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("galician") { return .analysisGalicianAnalyzer(try Elastic.Elasticsearch.AnalysisGalicianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("german") { return .analysisGermanAnalyzer(try Elastic.Elasticsearch.AnalysisGermanAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("greek") { return .analysisGreekAnalyzer(try Elastic.Elasticsearch.AnalysisGreekAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hindi") { return .analysisHindiAnalyzer(try Elastic.Elasticsearch.AnalysisHindiAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hungarian") { return .analysisHungarianAnalyzer(try Elastic.Elasticsearch.AnalysisHungarianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("indonesian") { return .analysisIndonesianAnalyzer(try Elastic.Elasticsearch.AnalysisIndonesianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("irish") { return .analysisIrishAnalyzer(try Elastic.Elasticsearch.AnalysisIrishAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("italian") { return .analysisItalianAnalyzer(try Elastic.Elasticsearch.AnalysisItalianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("latvian") { return .analysisLatvianAnalyzer(try Elastic.Elasticsearch.AnalysisLatvianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("lithuanian") { return .analysisLithuanianAnalyzer(try Elastic.Elasticsearch.AnalysisLithuanianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("norwegian") { return .analysisNorwegianAnalyzer(try Elastic.Elasticsearch.AnalysisNorwegianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("persian") { return .analysisPersianAnalyzer(try Elastic.Elasticsearch.AnalysisPersianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("portuguese") { return .analysisPortugueseAnalyzer(try Elastic.Elasticsearch.AnalysisPortugueseAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("romanian") { return .analysisRomanianAnalyzer(try Elastic.Elasticsearch.AnalysisRomanianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("russian") { return .analysisRussianAnalyzer(try Elastic.Elasticsearch.AnalysisRussianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("serbian") { return .analysisSerbianAnalyzer(try Elastic.Elasticsearch.AnalysisSerbianAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sorani") { return .analysisSoraniAnalyzer(try Elastic.Elasticsearch.AnalysisSoraniAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("spanish") { return .analysisSpanishAnalyzer(try Elastic.Elasticsearch.AnalysisSpanishAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("swedish") { return .analysisSwedishAnalyzer(try Elastic.Elasticsearch.AnalysisSwedishAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("turkish") { return .analysisTurkishAnalyzer(try Elastic.Elasticsearch.AnalysisTurkishAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("thai") { return .analysisThaiAnalyzer(try Elastic.Elasticsearch.AnalysisThaiAnalyzer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ukrainian") { return .analysisUkrainianAnalyzer(try Elastic.Elasticsearch.AnalysisUkrainianAnalyzer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .analysisCustomAnalyzer(let value): try Elastic.Elasticsearch.AnalysisCustomAnalyzer.coder.json(value)
                case .analysisFingerprintAnalyzer(let value): try Elastic.Elasticsearch.AnalysisFingerprintAnalyzer.coder.json(value)
                case .analysisKeywordAnalyzer(let value): try Elastic.Elasticsearch.AnalysisKeywordAnalyzer.coder.json(value)
                case .analysisNoriAnalyzer(let value): try Elastic.Elasticsearch.AnalysisNoriAnalyzer.coder.json(value)
                case .analysisPatternAnalyzer(let value): try Elastic.Elasticsearch.AnalysisPatternAnalyzer.coder.json(value)
                case .analysisSimpleAnalyzer(let value): try Elastic.Elasticsearch.AnalysisSimpleAnalyzer.coder.json(value)
                case .analysisStandardAnalyzer(let value): try Elastic.Elasticsearch.AnalysisStandardAnalyzer.coder.json(value)
                case .analysisStopAnalyzer(let value): try Elastic.Elasticsearch.AnalysisStopAnalyzer.coder.json(value)
                case .analysisWhitespaceAnalyzer(let value): try Elastic.Elasticsearch.AnalysisWhitespaceAnalyzer.coder.json(value)
                case .analysisIcuAnalyzer(let value): try Elastic.Elasticsearch.AnalysisIcuAnalyzer.coder.json(value)
                case .analysisPolishAnalyzer(let value): try Elastic.Elasticsearch.AnalysisPolishAnalyzer.coder.json(value)
                case .analysisKuromojiAnalyzer(let value): try Elastic.Elasticsearch.AnalysisKuromojiAnalyzer.coder.json(value)
                case .analysisSmartcnAnalyzer(let value): try Elastic.Elasticsearch.AnalysisSmartcnAnalyzer.coder.json(value)
                case .analysisSnowballAnalyzer(let value): try Elastic.Elasticsearch.AnalysisSnowballAnalyzer.coder.json(value)
                case .analysisArabicAnalyzer(let value): try Elastic.Elasticsearch.AnalysisArabicAnalyzer.coder.json(value)
                case .analysisArmenianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisArmenianAnalyzer.coder.json(value)
                case .analysisBasqueAnalyzer(let value): try Elastic.Elasticsearch.AnalysisBasqueAnalyzer.coder.json(value)
                case .analysisBengaliAnalyzer(let value): try Elastic.Elasticsearch.AnalysisBengaliAnalyzer.coder.json(value)
                case .analysisBrazilianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisBrazilianAnalyzer.coder.json(value)
                case .analysisBulgarianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisBulgarianAnalyzer.coder.json(value)
                case .analysisCatalanAnalyzer(let value): try Elastic.Elasticsearch.AnalysisCatalanAnalyzer.coder.json(value)
                case .analysisChineseAnalyzer(let value): try Elastic.Elasticsearch.AnalysisChineseAnalyzer.coder.json(value)
                case .analysisCjkAnalyzer(let value): try Elastic.Elasticsearch.AnalysisCjkAnalyzer.coder.json(value)
                case .analysisCzechAnalyzer(let value): try Elastic.Elasticsearch.AnalysisCzechAnalyzer.coder.json(value)
                case .analysisDanishAnalyzer(let value): try Elastic.Elasticsearch.AnalysisDanishAnalyzer.coder.json(value)
                case .analysisDutchAnalyzer(let value): try Elastic.Elasticsearch.AnalysisDutchAnalyzer.coder.json(value)
                case .analysisEnglishAnalyzer(let value): try Elastic.Elasticsearch.AnalysisEnglishAnalyzer.coder.json(value)
                case .analysisEstonianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisEstonianAnalyzer.coder.json(value)
                case .analysisFinnishAnalyzer(let value): try Elastic.Elasticsearch.AnalysisFinnishAnalyzer.coder.json(value)
                case .analysisFrenchAnalyzer(let value): try Elastic.Elasticsearch.AnalysisFrenchAnalyzer.coder.json(value)
                case .analysisGalicianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisGalicianAnalyzer.coder.json(value)
                case .analysisGermanAnalyzer(let value): try Elastic.Elasticsearch.AnalysisGermanAnalyzer.coder.json(value)
                case .analysisGreekAnalyzer(let value): try Elastic.Elasticsearch.AnalysisGreekAnalyzer.coder.json(value)
                case .analysisHindiAnalyzer(let value): try Elastic.Elasticsearch.AnalysisHindiAnalyzer.coder.json(value)
                case .analysisHungarianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisHungarianAnalyzer.coder.json(value)
                case .analysisIndonesianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisIndonesianAnalyzer.coder.json(value)
                case .analysisIrishAnalyzer(let value): try Elastic.Elasticsearch.AnalysisIrishAnalyzer.coder.json(value)
                case .analysisItalianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisItalianAnalyzer.coder.json(value)
                case .analysisLatvianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisLatvianAnalyzer.coder.json(value)
                case .analysisLithuanianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisLithuanianAnalyzer.coder.json(value)
                case .analysisNorwegianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisNorwegianAnalyzer.coder.json(value)
                case .analysisPersianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisPersianAnalyzer.coder.json(value)
                case .analysisPortugueseAnalyzer(let value): try Elastic.Elasticsearch.AnalysisPortugueseAnalyzer.coder.json(value)
                case .analysisRomanianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisRomanianAnalyzer.coder.json(value)
                case .analysisRussianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisRussianAnalyzer.coder.json(value)
                case .analysisSerbianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisSerbianAnalyzer.coder.json(value)
                case .analysisSoraniAnalyzer(let value): try Elastic.Elasticsearch.AnalysisSoraniAnalyzer.coder.json(value)
                case .analysisSpanishAnalyzer(let value): try Elastic.Elasticsearch.AnalysisSpanishAnalyzer.coder.json(value)
                case .analysisSwedishAnalyzer(let value): try Elastic.Elasticsearch.AnalysisSwedishAnalyzer.coder.json(value)
                case .analysisTurkishAnalyzer(let value): try Elastic.Elasticsearch.AnalysisTurkishAnalyzer.coder.json(value)
                case .analysisThaiAnalyzer(let value): try Elastic.Elasticsearch.AnalysisThaiAnalyzer.coder.json(value)
                case .analysisUkrainianAnalyzer(let value): try Elastic.Elasticsearch.AnalysisUkrainianAnalyzer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
