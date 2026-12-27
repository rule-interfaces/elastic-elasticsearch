public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum AggregationsCategorizeTextAnalyzer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case aggregationsCustomCategorizeTextAnalyzer(Elastic.Elasticsearch.AggregationsCustomCategorizeTextAnalyzer)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsCategorizeTextAnalyzer {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .aggregationsCustomCategorizeTextAnalyzer(try Elastic.Elasticsearch.AggregationsCustomCategorizeTextAnalyzer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .aggregationsCustomCategorizeTextAnalyzer(let value): try Elastic.Elasticsearch.AggregationsCustomCategorizeTextAnalyzer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
