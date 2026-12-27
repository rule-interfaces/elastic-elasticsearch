public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum ConnectorValidation: Hashable, Sendable, JSON.Coded {
        indirect case connectorLessThanValidation(Elastic.Elasticsearch.ConnectorLessThanValidation)
        indirect case connectorGreaterThanValidation(Elastic.Elasticsearch.ConnectorGreaterThanValidation)
        indirect case connectorListTypeValidation(Elastic.Elasticsearch.ConnectorListTypeValidation)
        indirect case connectorIncludedInValidation(Elastic.Elasticsearch.ConnectorIncludedInValidation)
        indirect case connectorRegexValidation(Elastic.Elasticsearch.ConnectorRegexValidation)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ConnectorValidation {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("less_than") { return .connectorLessThanValidation(try Elastic.Elasticsearch.ConnectorLessThanValidation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("greater_than") {
                    return .connectorGreaterThanValidation(try Elastic.Elasticsearch.ConnectorGreaterThanValidation.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("list_type") { return .connectorListTypeValidation(try Elastic.Elasticsearch.ConnectorListTypeValidation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("included_in") { return .connectorIncludedInValidation(try Elastic.Elasticsearch.ConnectorIncludedInValidation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("regex") { return .connectorRegexValidation(try Elastic.Elasticsearch.ConnectorRegexValidation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .connectorLessThanValidation(let value): try Elastic.Elasticsearch.ConnectorLessThanValidation.coder.json(value)
                case .connectorGreaterThanValidation(let value): try Elastic.Elasticsearch.ConnectorGreaterThanValidation.coder.json(value)
                case .connectorListTypeValidation(let value): try Elastic.Elasticsearch.ConnectorListTypeValidation.coder.json(value)
                case .connectorIncludedInValidation(let value): try Elastic.Elasticsearch.ConnectorIncludedInValidation.coder.json(value)
                case .connectorRegexValidation(let value): try Elastic.Elasticsearch.ConnectorRegexValidation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
