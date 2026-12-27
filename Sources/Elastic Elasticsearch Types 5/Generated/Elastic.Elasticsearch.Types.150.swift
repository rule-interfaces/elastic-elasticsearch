public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch {
    public enum AnalysisTokenFilterDefinition: Hashable, Sendable, JSON.Coded {
        indirect case analysisApostropheTokenFilter(Elastic.Elasticsearch.AnalysisApostropheTokenFilter)
        indirect case analysisArabicStemTokenFilter(Elastic.Elasticsearch.AnalysisArabicStemTokenFilter)
        indirect case analysisArabicNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisArabicNormalizationTokenFilter)
        indirect case analysisAsciiFoldingTokenFilter(Elastic.Elasticsearch.AnalysisAsciiFoldingTokenFilter)
        indirect case analysisBengaliNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisBengaliNormalizationTokenFilter)
        indirect case analysisBrazilianStemTokenFilter(Elastic.Elasticsearch.AnalysisBrazilianStemTokenFilter)
        indirect case analysisCjkBigramTokenFilter(Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter)
        indirect case analysisCjkWidthTokenFilter(Elastic.Elasticsearch.AnalysisCjkWidthTokenFilter)
        indirect case analysisClassicTokenFilter(Elastic.Elasticsearch.AnalysisClassicTokenFilter)
        indirect case analysisCommonGramsTokenFilter(Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter)
        indirect case analysisConditionTokenFilter(Elastic.Elasticsearch.AnalysisConditionTokenFilter)
        indirect case analysisCzechStemTokenFilter(Elastic.Elasticsearch.AnalysisCzechStemTokenFilter)
        indirect case analysisDecimalDigitTokenFilter(Elastic.Elasticsearch.AnalysisDecimalDigitTokenFilter)
        indirect case analysisDelimitedPayloadTokenFilter(Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter)
        indirect case analysisDutchStemTokenFilter(Elastic.Elasticsearch.AnalysisDutchStemTokenFilter)
        indirect case analysisEdgeNGramTokenFilter(Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter)
        indirect case analysisElisionTokenFilter(Elastic.Elasticsearch.AnalysisElisionTokenFilter)
        indirect case analysisFingerprintTokenFilter(Elastic.Elasticsearch.AnalysisFingerprintTokenFilter)
        indirect case analysisFlattenGraphTokenFilter(Elastic.Elasticsearch.AnalysisFlattenGraphTokenFilter)
        indirect case analysisFrenchStemTokenFilter(Elastic.Elasticsearch.AnalysisFrenchStemTokenFilter)
        indirect case analysisGermanNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisGermanNormalizationTokenFilter)
        indirect case analysisGermanStemTokenFilter(Elastic.Elasticsearch.AnalysisGermanStemTokenFilter)
        indirect case analysisHindiNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisHindiNormalizationTokenFilter)
        indirect case analysisHunspellTokenFilter(Elastic.Elasticsearch.AnalysisHunspellTokenFilter)
        indirect case analysisHyphenationDecompounderTokenFilter(Elastic.Elasticsearch.AnalysisHyphenationDecompounderTokenFilter)
        indirect case analysisIndicNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisIndicNormalizationTokenFilter)
        indirect case analysisKeepTypesTokenFilter(Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter)
        indirect case analysisKeepWordsTokenFilter(Elastic.Elasticsearch.AnalysisKeepWordsTokenFilter)
        indirect case analysisKeywordMarkerTokenFilter(Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter)
        indirect case analysisKeywordRepeatTokenFilter(Elastic.Elasticsearch.AnalysisKeywordRepeatTokenFilter)
        indirect case analysisKStemTokenFilter(Elastic.Elasticsearch.AnalysisKStemTokenFilter)
        indirect case analysisLengthTokenFilter(Elastic.Elasticsearch.AnalysisLengthTokenFilter)
        indirect case analysisLimitTokenCountTokenFilter(Elastic.Elasticsearch.AnalysisLimitTokenCountTokenFilter)
        indirect case analysisLowercaseTokenFilter(Elastic.Elasticsearch.AnalysisLowercaseTokenFilter)
        indirect case analysisMinHashTokenFilter(Elastic.Elasticsearch.AnalysisMinHashTokenFilter)
        indirect case analysisMultiplexerTokenFilter(Elastic.Elasticsearch.AnalysisMultiplexerTokenFilter)
        indirect case analysisNGramTokenFilter(Elastic.Elasticsearch.AnalysisNGramTokenFilter)
        indirect case analysisNoriPartOfSpeechTokenFilter(Elastic.Elasticsearch.AnalysisNoriPartOfSpeechTokenFilter)
        indirect case analysisPatternCaptureTokenFilter(Elastic.Elasticsearch.AnalysisPatternCaptureTokenFilter)
        indirect case analysisPatternReplaceTokenFilter(Elastic.Elasticsearch.AnalysisPatternReplaceTokenFilter)
        indirect case analysisPersianNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisPersianNormalizationTokenFilter)
        indirect case analysisPersianStemTokenFilter(Elastic.Elasticsearch.AnalysisPersianStemTokenFilter)
        indirect case analysisPorterStemTokenFilter(Elastic.Elasticsearch.AnalysisPorterStemTokenFilter)
        indirect case analysisPredicateTokenFilter(Elastic.Elasticsearch.AnalysisPredicateTokenFilter)
        indirect case analysisRemoveDuplicatesTokenFilter(Elastic.Elasticsearch.AnalysisRemoveDuplicatesTokenFilter)
        indirect case analysisReverseTokenFilter(Elastic.Elasticsearch.AnalysisReverseTokenFilter)
        indirect case analysisRussianStemTokenFilter(Elastic.Elasticsearch.AnalysisRussianStemTokenFilter)
        indirect case analysisScandinavianFoldingTokenFilter(Elastic.Elasticsearch.AnalysisScandinavianFoldingTokenFilter)
        indirect case analysisScandinavianNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisScandinavianNormalizationTokenFilter)
        indirect case analysisSerbianNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisSerbianNormalizationTokenFilter)
        indirect case analysisShingleTokenFilter(Elastic.Elasticsearch.AnalysisShingleTokenFilter)
        indirect case analysisSnowballTokenFilter(Elastic.Elasticsearch.AnalysisSnowballTokenFilter)
        indirect case analysisSoraniNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisSoraniNormalizationTokenFilter)
        indirect case analysisStemmerOverrideTokenFilter(Elastic.Elasticsearch.AnalysisStemmerOverrideTokenFilter)
        indirect case analysisStemmerTokenFilter(Elastic.Elasticsearch.AnalysisStemmerTokenFilter)
        indirect case analysisStopTokenFilter(Elastic.Elasticsearch.AnalysisStopTokenFilter)
        indirect case analysisSynonymGraphTokenFilter(Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter)
        indirect case analysisSynonymTokenFilter(Elastic.Elasticsearch.AnalysisSynonymTokenFilter)
        indirect case analysisTrimTokenFilter(Elastic.Elasticsearch.AnalysisTrimTokenFilter)
        indirect case analysisTruncateTokenFilter(Elastic.Elasticsearch.AnalysisTruncateTokenFilter)
        indirect case analysisUniqueTokenFilter(Elastic.Elasticsearch.AnalysisUniqueTokenFilter)
        indirect case analysisUppercaseTokenFilter(Elastic.Elasticsearch.AnalysisUppercaseTokenFilter)
        indirect case analysisWordDelimiterGraphTokenFilter(Elastic.Elasticsearch.AnalysisWordDelimiterGraphTokenFilter)
        indirect case analysisWordDelimiterTokenFilter(Elastic.Elasticsearch.AnalysisWordDelimiterTokenFilter)
        indirect case analysisJaStopTokenFilter(Elastic.Elasticsearch.AnalysisJaStopTokenFilter)
        indirect case analysisKuromojiStemmerTokenFilter(Elastic.Elasticsearch.AnalysisKuromojiStemmerTokenFilter)
        indirect case analysisKuromojiReadingFormTokenFilter(Elastic.Elasticsearch.AnalysisKuromojiReadingFormTokenFilter)
        indirect case analysisKuromojiPartOfSpeechTokenFilter(Elastic.Elasticsearch.AnalysisKuromojiPartOfSpeechTokenFilter)
        indirect case analysisIcuCollationTokenFilter(Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter)
        indirect case analysisIcuFoldingTokenFilter(Elastic.Elasticsearch.AnalysisIcuFoldingTokenFilter)
        indirect case analysisIcuNormalizationTokenFilter(Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter)
        indirect case analysisIcuTransformTokenFilter(Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter)
        indirect case analysisPhoneticTokenFilter(Elastic.Elasticsearch.AnalysisPhoneticTokenFilter)
        indirect case analysisPolishStemTokenFilter(Elastic.Elasticsearch.AnalysisPolishStemTokenFilter)
        indirect case analysisPolishStopTokenFilter(Elastic.Elasticsearch.AnalysisPolishStopTokenFilter)
        indirect case analysisDictionaryDecompounderTokenFilter(Elastic.Elasticsearch.AnalysisDictionaryDecompounderTokenFilter)
        indirect case analysisSmartcnStopTokenFilter(Elastic.Elasticsearch.AnalysisSmartcnStopTokenFilter)
        indirect case analysisSmartcnWordTokenFilter(Elastic.Elasticsearch.AnalysisSmartcnWordTokenFilter)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisTokenFilterDefinition {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("condition") { return .analysisConditionTokenFilter(try Elastic.Elasticsearch.AnalysisConditionTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hunspell") { return .analysisHunspellTokenFilter(try Elastic.Elasticsearch.AnalysisHunspellTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hyphenation_decompounder") {
                    return .analysisHyphenationDecompounderTokenFilter(try Elastic.Elasticsearch.AnalysisHyphenationDecompounderTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("keep_types") { return .analysisKeepTypesTokenFilter(try Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multiplexer") { return .analysisMultiplexerTokenFilter(try Elastic.Elasticsearch.AnalysisMultiplexerTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("pattern_capture") {
                    return .analysisPatternCaptureTokenFilter(try Elastic.Elasticsearch.AnalysisPatternCaptureTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("pattern_replace") {
                    return .analysisPatternReplaceTokenFilter(try Elastic.Elasticsearch.AnalysisPatternReplaceTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("predicate_token_filter") {
                    return .analysisPredicateTokenFilter(try Elastic.Elasticsearch.AnalysisPredicateTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("kuromoji_stemmer") {
                    return .analysisKuromojiStemmerTokenFilter(try Elastic.Elasticsearch.AnalysisKuromojiStemmerTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("kuromoji_readingform") {
                    return .analysisKuromojiReadingFormTokenFilter(try Elastic.Elasticsearch.AnalysisKuromojiReadingFormTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("kuromoji_part_of_speech") {
                    return .analysisKuromojiPartOfSpeechTokenFilter(try Elastic.Elasticsearch.AnalysisKuromojiPartOfSpeechTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("icu_folding") { return .analysisIcuFoldingTokenFilter(try Elastic.Elasticsearch.AnalysisIcuFoldingTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("icu_normalizer") {
                    return .analysisIcuNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("icu_transform") {
                    return .analysisIcuTransformTokenFilter(try Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("phonetic") { return .analysisPhoneticTokenFilter(try Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apostrophe") { return .analysisApostropheTokenFilter(try Elastic.Elasticsearch.AnalysisApostropheTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("arabic_stem") { return .analysisArabicStemTokenFilter(try Elastic.Elasticsearch.AnalysisArabicStemTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("arabic_normalization") {
                    return .analysisArabicNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisArabicNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("asciifolding") {
                    return .analysisAsciiFoldingTokenFilter(try Elastic.Elasticsearch.AnalysisAsciiFoldingTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("bengali_normalization") {
                    return .analysisBengaliNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisBengaliNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("brazilian_stem") {
                    return .analysisBrazilianStemTokenFilter(try Elastic.Elasticsearch.AnalysisBrazilianStemTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cjk_bigram") { return .analysisCjkBigramTokenFilter(try Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cjk_width") { return .analysisCjkWidthTokenFilter(try Elastic.Elasticsearch.AnalysisCjkWidthTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("classic") { return .analysisClassicTokenFilter(try Elastic.Elasticsearch.AnalysisClassicTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("common_grams") {
                    return .analysisCommonGramsTokenFilter(try Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("czech_stem") { return .analysisCzechStemTokenFilter(try Elastic.Elasticsearch.AnalysisCzechStemTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("decimal_digit") {
                    return .analysisDecimalDigitTokenFilter(try Elastic.Elasticsearch.AnalysisDecimalDigitTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("delimited_payload") {
                    return .analysisDelimitedPayloadTokenFilter(try Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("dutch_stem") { return .analysisDutchStemTokenFilter(try Elastic.Elasticsearch.AnalysisDutchStemTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("edge_ngram") { return .analysisEdgeNGramTokenFilter(try Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("elision") { return .analysisElisionTokenFilter(try Elastic.Elasticsearch.AnalysisElisionTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("fingerprint") { return .analysisFingerprintTokenFilter(try Elastic.Elasticsearch.AnalysisFingerprintTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("flatten_graph") {
                    return .analysisFlattenGraphTokenFilter(try Elastic.Elasticsearch.AnalysisFlattenGraphTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("french_stem") { return .analysisFrenchStemTokenFilter(try Elastic.Elasticsearch.AnalysisFrenchStemTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("german_normalization") {
                    return .analysisGermanNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisGermanNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("german_stem") { return .analysisGermanStemTokenFilter(try Elastic.Elasticsearch.AnalysisGermanStemTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hindi_normalization") {
                    return .analysisHindiNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisHindiNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("indic_normalization") {
                    return .analysisIndicNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisIndicNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("keep") { return .analysisKeepWordsTokenFilter(try Elastic.Elasticsearch.AnalysisKeepWordsTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("keyword_marker") {
                    return .analysisKeywordMarkerTokenFilter(try Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("keyword_repeat") {
                    return .analysisKeywordRepeatTokenFilter(try Elastic.Elasticsearch.AnalysisKeywordRepeatTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("kstem") { return .analysisKStemTokenFilter(try Elastic.Elasticsearch.AnalysisKStemTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("length") { return .analysisLengthTokenFilter(try Elastic.Elasticsearch.AnalysisLengthTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("limit") {
                    return .analysisLimitTokenCountTokenFilter(try Elastic.Elasticsearch.AnalysisLimitTokenCountTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("lowercase") { return .analysisLowercaseTokenFilter(try Elastic.Elasticsearch.AnalysisLowercaseTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("min_hash") { return .analysisMinHashTokenFilter(try Elastic.Elasticsearch.AnalysisMinHashTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ngram") { return .analysisNGramTokenFilter(try Elastic.Elasticsearch.AnalysisNGramTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("nori_part_of_speech") {
                    return .analysisNoriPartOfSpeechTokenFilter(try Elastic.Elasticsearch.AnalysisNoriPartOfSpeechTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("persian_normalization") {
                    return .analysisPersianNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisPersianNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("persian_stem") {
                    return .analysisPersianStemTokenFilter(try Elastic.Elasticsearch.AnalysisPersianStemTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("porter_stem") { return .analysisPorterStemTokenFilter(try Elastic.Elasticsearch.AnalysisPorterStemTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("remove_duplicates") {
                    return .analysisRemoveDuplicatesTokenFilter(try Elastic.Elasticsearch.AnalysisRemoveDuplicatesTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reverse") { return .analysisReverseTokenFilter(try Elastic.Elasticsearch.AnalysisReverseTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("russian_stem") {
                    return .analysisRussianStemTokenFilter(try Elastic.Elasticsearch.AnalysisRussianStemTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("scandinavian_folding") {
                    return .analysisScandinavianFoldingTokenFilter(try Elastic.Elasticsearch.AnalysisScandinavianFoldingTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("scandinavian_normalization") {
                    return .analysisScandinavianNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisScandinavianNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("serbian_normalization") {
                    return .analysisSerbianNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisSerbianNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("shingle") { return .analysisShingleTokenFilter(try Elastic.Elasticsearch.AnalysisShingleTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("snowball") { return .analysisSnowballTokenFilter(try Elastic.Elasticsearch.AnalysisSnowballTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sorani_normalization") {
                    return .analysisSoraniNormalizationTokenFilter(try Elastic.Elasticsearch.AnalysisSoraniNormalizationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("stemmer_override") {
                    return .analysisStemmerOverrideTokenFilter(try Elastic.Elasticsearch.AnalysisStemmerOverrideTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("stemmer") { return .analysisStemmerTokenFilter(try Elastic.Elasticsearch.AnalysisStemmerTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("stop") { return .analysisStopTokenFilter(try Elastic.Elasticsearch.AnalysisStopTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("synonym_graph") {
                    return .analysisSynonymGraphTokenFilter(try Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("synonym") { return .analysisSynonymTokenFilter(try Elastic.Elasticsearch.AnalysisSynonymTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("trim") { return .analysisTrimTokenFilter(try Elastic.Elasticsearch.AnalysisTrimTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("truncate") { return .analysisTruncateTokenFilter(try Elastic.Elasticsearch.AnalysisTruncateTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unique") { return .analysisUniqueTokenFilter(try Elastic.Elasticsearch.AnalysisUniqueTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("uppercase") { return .analysisUppercaseTokenFilter(try Elastic.Elasticsearch.AnalysisUppercaseTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("word_delimiter_graph") {
                    return .analysisWordDelimiterGraphTokenFilter(try Elastic.Elasticsearch.AnalysisWordDelimiterGraphTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("word_delimiter") {
                    return .analysisWordDelimiterTokenFilter(try Elastic.Elasticsearch.AnalysisWordDelimiterTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ja_stop") { return .analysisJaStopTokenFilter(try Elastic.Elasticsearch.AnalysisJaStopTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("icu_collation") {
                    return .analysisIcuCollationTokenFilter(try Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("polish_stem") { return .analysisPolishStemTokenFilter(try Elastic.Elasticsearch.AnalysisPolishStemTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("polish_stop") { return .analysisPolishStopTokenFilter(try Elastic.Elasticsearch.AnalysisPolishStopTokenFilter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dictionary_decompounder") {
                    return .analysisDictionaryDecompounderTokenFilter(try Elastic.Elasticsearch.AnalysisDictionaryDecompounderTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("smartcn_stop") {
                    return .analysisSmartcnStopTokenFilter(try Elastic.Elasticsearch.AnalysisSmartcnStopTokenFilter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("smartcn_word") {
                    return .analysisSmartcnWordTokenFilter(try Elastic.Elasticsearch.AnalysisSmartcnWordTokenFilter.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .analysisApostropheTokenFilter(let value): try Elastic.Elasticsearch.AnalysisApostropheTokenFilter.coder.json(value)
                case .analysisArabicStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisArabicStemTokenFilter.coder.json(value)
                case .analysisArabicNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisArabicNormalizationTokenFilter.coder.json(value)
                case .analysisAsciiFoldingTokenFilter(let value): try Elastic.Elasticsearch.AnalysisAsciiFoldingTokenFilter.coder.json(value)
                case .analysisBengaliNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisBengaliNormalizationTokenFilter.coder.json(value)
                case .analysisBrazilianStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisBrazilianStemTokenFilter.coder.json(value)
                case .analysisCjkBigramTokenFilter(let value): try Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter.coder.json(value)
                case .analysisCjkWidthTokenFilter(let value): try Elastic.Elasticsearch.AnalysisCjkWidthTokenFilter.coder.json(value)
                case .analysisClassicTokenFilter(let value): try Elastic.Elasticsearch.AnalysisClassicTokenFilter.coder.json(value)
                case .analysisCommonGramsTokenFilter(let value): try Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter.coder.json(value)
                case .analysisConditionTokenFilter(let value): try Elastic.Elasticsearch.AnalysisConditionTokenFilter.coder.json(value)
                case .analysisCzechStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisCzechStemTokenFilter.coder.json(value)
                case .analysisDecimalDigitTokenFilter(let value): try Elastic.Elasticsearch.AnalysisDecimalDigitTokenFilter.coder.json(value)
                case .analysisDelimitedPayloadTokenFilter(let value): try Elastic.Elasticsearch.AnalysisDelimitedPayloadTokenFilter.coder.json(value)
                case .analysisDutchStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisDutchStemTokenFilter.coder.json(value)
                case .analysisEdgeNGramTokenFilter(let value): try Elastic.Elasticsearch.AnalysisEdgeNGramTokenFilter.coder.json(value)
                case .analysisElisionTokenFilter(let value): try Elastic.Elasticsearch.AnalysisElisionTokenFilter.coder.json(value)
                case .analysisFingerprintTokenFilter(let value): try Elastic.Elasticsearch.AnalysisFingerprintTokenFilter.coder.json(value)
                case .analysisFlattenGraphTokenFilter(let value): try Elastic.Elasticsearch.AnalysisFlattenGraphTokenFilter.coder.json(value)
                case .analysisFrenchStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisFrenchStemTokenFilter.coder.json(value)
                case .analysisGermanNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisGermanNormalizationTokenFilter.coder.json(value)
                case .analysisGermanStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisGermanStemTokenFilter.coder.json(value)
                case .analysisHindiNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisHindiNormalizationTokenFilter.coder.json(value)
                case .analysisHunspellTokenFilter(let value): try Elastic.Elasticsearch.AnalysisHunspellTokenFilter.coder.json(value)
                case .analysisHyphenationDecompounderTokenFilter(let value): try Elastic.Elasticsearch.AnalysisHyphenationDecompounderTokenFilter.coder.json(value)
                case .analysisIndicNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisIndicNormalizationTokenFilter.coder.json(value)
                case .analysisKeepTypesTokenFilter(let value): try Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter.coder.json(value)
                case .analysisKeepWordsTokenFilter(let value): try Elastic.Elasticsearch.AnalysisKeepWordsTokenFilter.coder.json(value)
                case .analysisKeywordMarkerTokenFilter(let value): try Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter.coder.json(value)
                case .analysisKeywordRepeatTokenFilter(let value): try Elastic.Elasticsearch.AnalysisKeywordRepeatTokenFilter.coder.json(value)
                case .analysisKStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisKStemTokenFilter.coder.json(value)
                case .analysisLengthTokenFilter(let value): try Elastic.Elasticsearch.AnalysisLengthTokenFilter.coder.json(value)
                case .analysisLimitTokenCountTokenFilter(let value): try Elastic.Elasticsearch.AnalysisLimitTokenCountTokenFilter.coder.json(value)
                case .analysisLowercaseTokenFilter(let value): try Elastic.Elasticsearch.AnalysisLowercaseTokenFilter.coder.json(value)
                case .analysisMinHashTokenFilter(let value): try Elastic.Elasticsearch.AnalysisMinHashTokenFilter.coder.json(value)
                case .analysisMultiplexerTokenFilter(let value): try Elastic.Elasticsearch.AnalysisMultiplexerTokenFilter.coder.json(value)
                case .analysisNGramTokenFilter(let value): try Elastic.Elasticsearch.AnalysisNGramTokenFilter.coder.json(value)
                case .analysisNoriPartOfSpeechTokenFilter(let value): try Elastic.Elasticsearch.AnalysisNoriPartOfSpeechTokenFilter.coder.json(value)
                case .analysisPatternCaptureTokenFilter(let value): try Elastic.Elasticsearch.AnalysisPatternCaptureTokenFilter.coder.json(value)
                case .analysisPatternReplaceTokenFilter(let value): try Elastic.Elasticsearch.AnalysisPatternReplaceTokenFilter.coder.json(value)
                case .analysisPersianNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisPersianNormalizationTokenFilter.coder.json(value)
                case .analysisPersianStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisPersianStemTokenFilter.coder.json(value)
                case .analysisPorterStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisPorterStemTokenFilter.coder.json(value)
                case .analysisPredicateTokenFilter(let value): try Elastic.Elasticsearch.AnalysisPredicateTokenFilter.coder.json(value)
                case .analysisRemoveDuplicatesTokenFilter(let value): try Elastic.Elasticsearch.AnalysisRemoveDuplicatesTokenFilter.coder.json(value)
                case .analysisReverseTokenFilter(let value): try Elastic.Elasticsearch.AnalysisReverseTokenFilter.coder.json(value)
                case .analysisRussianStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisRussianStemTokenFilter.coder.json(value)
                case .analysisScandinavianFoldingTokenFilter(let value): try Elastic.Elasticsearch.AnalysisScandinavianFoldingTokenFilter.coder.json(value)
                case .analysisScandinavianNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisScandinavianNormalizationTokenFilter.coder.json(value)
                case .analysisSerbianNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisSerbianNormalizationTokenFilter.coder.json(value)
                case .analysisShingleTokenFilter(let value): try Elastic.Elasticsearch.AnalysisShingleTokenFilter.coder.json(value)
                case .analysisSnowballTokenFilter(let value): try Elastic.Elasticsearch.AnalysisSnowballTokenFilter.coder.json(value)
                case .analysisSoraniNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisSoraniNormalizationTokenFilter.coder.json(value)
                case .analysisStemmerOverrideTokenFilter(let value): try Elastic.Elasticsearch.AnalysisStemmerOverrideTokenFilter.coder.json(value)
                case .analysisStemmerTokenFilter(let value): try Elastic.Elasticsearch.AnalysisStemmerTokenFilter.coder.json(value)
                case .analysisStopTokenFilter(let value): try Elastic.Elasticsearch.AnalysisStopTokenFilter.coder.json(value)
                case .analysisSynonymGraphTokenFilter(let value): try Elastic.Elasticsearch.AnalysisSynonymGraphTokenFilter.coder.json(value)
                case .analysisSynonymTokenFilter(let value): try Elastic.Elasticsearch.AnalysisSynonymTokenFilter.coder.json(value)
                case .analysisTrimTokenFilter(let value): try Elastic.Elasticsearch.AnalysisTrimTokenFilter.coder.json(value)
                case .analysisTruncateTokenFilter(let value): try Elastic.Elasticsearch.AnalysisTruncateTokenFilter.coder.json(value)
                case .analysisUniqueTokenFilter(let value): try Elastic.Elasticsearch.AnalysisUniqueTokenFilter.coder.json(value)
                case .analysisUppercaseTokenFilter(let value): try Elastic.Elasticsearch.AnalysisUppercaseTokenFilter.coder.json(value)
                case .analysisWordDelimiterGraphTokenFilter(let value): try Elastic.Elasticsearch.AnalysisWordDelimiterGraphTokenFilter.coder.json(value)
                case .analysisWordDelimiterTokenFilter(let value): try Elastic.Elasticsearch.AnalysisWordDelimiterTokenFilter.coder.json(value)
                case .analysisJaStopTokenFilter(let value): try Elastic.Elasticsearch.AnalysisJaStopTokenFilter.coder.json(value)
                case .analysisKuromojiStemmerTokenFilter(let value): try Elastic.Elasticsearch.AnalysisKuromojiStemmerTokenFilter.coder.json(value)
                case .analysisKuromojiReadingFormTokenFilter(let value): try Elastic.Elasticsearch.AnalysisKuromojiReadingFormTokenFilter.coder.json(value)
                case .analysisKuromojiPartOfSpeechTokenFilter(let value): try Elastic.Elasticsearch.AnalysisKuromojiPartOfSpeechTokenFilter.coder.json(value)
                case .analysisIcuCollationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.coder.json(value)
                case .analysisIcuFoldingTokenFilter(let value): try Elastic.Elasticsearch.AnalysisIcuFoldingTokenFilter.coder.json(value)
                case .analysisIcuNormalizationTokenFilter(let value): try Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter.coder.json(value)
                case .analysisIcuTransformTokenFilter(let value): try Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter.coder.json(value)
                case .analysisPhoneticTokenFilter(let value): try Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.coder.json(value)
                case .analysisPolishStemTokenFilter(let value): try Elastic.Elasticsearch.AnalysisPolishStemTokenFilter.coder.json(value)
                case .analysisPolishStopTokenFilter(let value): try Elastic.Elasticsearch.AnalysisPolishStopTokenFilter.coder.json(value)
                case .analysisDictionaryDecompounderTokenFilter(let value): try Elastic.Elasticsearch.AnalysisDictionaryDecompounderTokenFilter.coder.json(value)
                case .analysisSmartcnStopTokenFilter(let value): try Elastic.Elasticsearch.AnalysisSmartcnStopTokenFilter.coder.json(value)
                case .analysisSmartcnWordTokenFilter(let value): try Elastic.Elasticsearch.AnalysisSmartcnWordTokenFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
