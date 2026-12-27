public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum AggregationsPercentiles: Hashable, Sendable, JSON.Coded {
        indirect case typesAggregationsKeyedPercentiles([String: Elastic.Elasticsearch.AggregationsPercentiles.TypesAggregationsKeyedPercentiles])
        indirect case list([Elastic.Elasticsearch.AggregationsArrayPercentilesItem])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsPercentiles.TypesAggregationsKeyedPercentiles {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsPercentiles {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    return .typesAggregationsKeyedPercentiles(try JSON.Dictionary(Elastic.Elasticsearch.AggregationsPercentiles.TypesAggregationsKeyedPercentiles.coder).parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.AggregationsArrayPercentilesItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesAggregationsKeyedPercentiles(let value): try JSON.Dictionary(Elastic.Elasticsearch.AggregationsPercentiles.TypesAggregationsKeyedPercentiles.coder).json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.AggregationsArrayPercentilesItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsPercentiles {
    public enum TypesAggregationsKeyedPercentiles: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case text2(String)
        case other(JSON)
    }
}
