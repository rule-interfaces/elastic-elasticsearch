public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON

extension Elastic.Elasticsearch {
    public enum IndicesSettingsSimilarity: Hashable, Sendable, JSON.Coded {
        indirect case indicesSettingsSimilarityBm25(Elastic.Elasticsearch.IndicesSettingsSimilarityBm25)
        indirect case indicesSettingsSimilarityBoolean(Elastic.Elasticsearch.IndicesSettingsSimilarityBoolean)
        indirect case indicesSettingsSimilarityDfi(Elastic.Elasticsearch.IndicesSettingsSimilarityDfi)
        indirect case indicesSettingsSimilarityDfr(Elastic.Elasticsearch.IndicesSettingsSimilarityDfr)
        indirect case indicesSettingsSimilarityIb(Elastic.Elasticsearch.IndicesSettingsSimilarityIb)
        indirect case indicesSettingsSimilarityLmd(Elastic.Elasticsearch.IndicesSettingsSimilarityLmd)
        indirect case indicesSettingsSimilarityLmj(Elastic.Elasticsearch.IndicesSettingsSimilarityLmj)
        indirect case indicesSettingsSimilarityScripted(Elastic.Elasticsearch.IndicesSettingsSimilarityScripted)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarity {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("DFR") { return .indicesSettingsSimilarityDfr(try Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IB") { return .indicesSettingsSimilarityIb(try Elastic.Elasticsearch.IndicesSettingsSimilarityIb.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DFI") { return .indicesSettingsSimilarityDfi(try Elastic.Elasticsearch.IndicesSettingsSimilarityDfi.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("scripted") {
                    return .indicesSettingsSimilarityScripted(try Elastic.Elasticsearch.IndicesSettingsSimilarityScripted.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("BM25") { return .indicesSettingsSimilarityBm25(try Elastic.Elasticsearch.IndicesSettingsSimilarityBm25.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("boolean") { return .indicesSettingsSimilarityBoolean(try Elastic.Elasticsearch.IndicesSettingsSimilarityBoolean.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("LMDirichlet") { return .indicesSettingsSimilarityLmd(try Elastic.Elasticsearch.IndicesSettingsSimilarityLmd.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("LMJelinekMercer") { return .indicesSettingsSimilarityLmj(try Elastic.Elasticsearch.IndicesSettingsSimilarityLmj.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .indicesSettingsSimilarityBm25(let value): try Elastic.Elasticsearch.IndicesSettingsSimilarityBm25.coder.json(value)
                case .indicesSettingsSimilarityBoolean(let value): try Elastic.Elasticsearch.IndicesSettingsSimilarityBoolean.coder.json(value)
                case .indicesSettingsSimilarityDfi(let value): try Elastic.Elasticsearch.IndicesSettingsSimilarityDfi.coder.json(value)
                case .indicesSettingsSimilarityDfr(let value): try Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.coder.json(value)
                case .indicesSettingsSimilarityIb(let value): try Elastic.Elasticsearch.IndicesSettingsSimilarityIb.coder.json(value)
                case .indicesSettingsSimilarityLmd(let value): try Elastic.Elasticsearch.IndicesSettingsSimilarityLmd.coder.json(value)
                case .indicesSettingsSimilarityLmj(let value): try Elastic.Elasticsearch.IndicesSettingsSimilarityLmj.coder.json(value)
                case .indicesSettingsSimilarityScripted(let value): try Elastic.Elasticsearch.IndicesSettingsSimilarityScripted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
