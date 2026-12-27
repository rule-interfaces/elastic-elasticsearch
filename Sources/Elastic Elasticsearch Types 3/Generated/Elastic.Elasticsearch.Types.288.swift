public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum MappingDocValues: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case mappingDocValuesConfig(Elastic.Elasticsearch.MappingDocValuesConfig)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingDocValues {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .mappingDocValuesConfig(try Elastic.Elasticsearch.MappingDocValuesConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .mappingDocValuesConfig(let value): try Elastic.Elasticsearch.MappingDocValuesConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
