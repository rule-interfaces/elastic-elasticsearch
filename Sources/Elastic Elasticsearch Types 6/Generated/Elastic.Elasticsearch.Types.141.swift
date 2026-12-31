public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum MlCategorizationAnalyzer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case mlCategorizationAnalyzerDefinition(Elastic.Elasticsearch.MlCategorizationAnalyzerDefinition)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MlCategorizationAnalyzer {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .mlCategorizationAnalyzerDefinition(try Elastic.Elasticsearch.MlCategorizationAnalyzerDefinition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .mlCategorizationAnalyzerDefinition(let value): try Elastic.Elasticsearch.MlCategorizationAnalyzerDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
