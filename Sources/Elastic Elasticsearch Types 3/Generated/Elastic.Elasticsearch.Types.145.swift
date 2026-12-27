public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum AggregationsMovingAverageAggregation: Hashable, Sendable, JSON.Coded {
        indirect case aggregationsLinearMovingAverageAggregation(Elastic.Elasticsearch.AggregationsLinearMovingAverageAggregation)
        indirect case aggregationsSimpleMovingAverageAggregation(Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation)
        indirect case aggregationsEwmaMovingAverageAggregation(Elastic.Elasticsearch.AggregationsEwmaMovingAverageAggregation)
        indirect case aggregationsHoltMovingAverageAggregation(Elastic.Elasticsearch.AggregationsHoltMovingAverageAggregation)
        indirect case aggregationsHoltWintersMovingAverageAggregation(Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsMovingAverageAggregation {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["model"] == .string("linear") {
                    return .aggregationsLinearMovingAverageAggregation(try Elastic.Elasticsearch.AggregationsLinearMovingAverageAggregation.coder.parse(json: json))
                }
                if json.isObject && json["model"] == .string("simple") {
                    return .aggregationsSimpleMovingAverageAggregation(try Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation.coder.parse(json: json))
                }
                if json.isObject && json["model"] == .string("ewma") {
                    return .aggregationsEwmaMovingAverageAggregation(try Elastic.Elasticsearch.AggregationsEwmaMovingAverageAggregation.coder.parse(json: json))
                }
                if json.isObject && json["model"] == .string("holt") {
                    return .aggregationsHoltMovingAverageAggregation(try Elastic.Elasticsearch.AggregationsHoltMovingAverageAggregation.coder.parse(json: json))
                }
                if json.isObject && json["model"] == .string("holt_winters") {
                    return .aggregationsHoltWintersMovingAverageAggregation(try Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aggregationsLinearMovingAverageAggregation(let value): try Elastic.Elasticsearch.AggregationsLinearMovingAverageAggregation.coder.json(value)
                case .aggregationsSimpleMovingAverageAggregation(let value): try Elastic.Elasticsearch.AggregationsSimpleMovingAverageAggregation.coder.json(value)
                case .aggregationsEwmaMovingAverageAggregation(let value): try Elastic.Elasticsearch.AggregationsEwmaMovingAverageAggregation.coder.json(value)
                case .aggregationsHoltMovingAverageAggregation(let value): try Elastic.Elasticsearch.AggregationsHoltMovingAverageAggregation.coder.json(value)
                case .aggregationsHoltWintersMovingAverageAggregation(let value): try Elastic.Elasticsearch.AggregationsHoltWintersMovingAverageAggregation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
