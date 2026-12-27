public import Elastic_Elasticsearch_Types_1
public import Form

extension Elastic.Elasticsearch {
    public indirect enum TypesSlicesForm: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case auto(String)
        case other(String)
    }
}

extension Elastic.Elasticsearch.TypesSlicesForm {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Int64.fields, node) { return .integer(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .auto(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .auto(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}
