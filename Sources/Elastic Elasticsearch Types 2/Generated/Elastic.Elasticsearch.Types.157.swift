public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum AnalysisNormalizer: Hashable, Sendable, JSON.Coded {
        indirect case analysisLowercaseNormalizer(Elastic.Elasticsearch.AnalysisLowercaseNormalizer)
        indirect case analysisCustomNormalizer(Elastic.Elasticsearch.AnalysisCustomNormalizer)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisNormalizer {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("lowercase") { return .analysisLowercaseNormalizer(try Elastic.Elasticsearch.AnalysisLowercaseNormalizer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .analysisCustomNormalizer(try Elastic.Elasticsearch.AnalysisCustomNormalizer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .analysisLowercaseNormalizer(let value): try Elastic.Elasticsearch.AnalysisLowercaseNormalizer.coder.json(value)
                case .analysisCustomNormalizer(let value): try Elastic.Elasticsearch.AnalysisCustomNormalizer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
