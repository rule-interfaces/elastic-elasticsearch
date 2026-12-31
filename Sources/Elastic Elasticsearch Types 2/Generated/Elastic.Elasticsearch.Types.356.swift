public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum AnalysisStopWords: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.AnalysisStopWordLanguage)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisStopWords {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .any(try Elastic.Elasticsearch.AnalysisStopWordLanguage.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.AnalysisStopWordLanguage.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
