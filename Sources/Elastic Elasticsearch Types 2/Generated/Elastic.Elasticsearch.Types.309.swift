public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum SecurityRestrictionWorkflow: Hashable, Sendable, JSON.Coded {
        indirect case searchApplicationQuery(String)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityRestrictionWorkflow {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("search_application_query")].contains(json) { return .searchApplicationQuery(try String.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchApplicationQuery(let value): try String.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
