public import Elastic_Elasticsearch_Types_1
public import Form

extension Elastic.Elasticsearch {
    public indirect enum GlobalSearchTypesSourceConfigParamForm: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case any(Elastic.Elasticsearch.FieldsForm)
    }
}

extension Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Bool.fields, node) { return .flag(value) }
                if let value = Elastic.Elasticsearch.read(Elastic.Elasticsearch.FieldsForm.fields, node) { return .any(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .any(let value): try Elastic.Elasticsearch.FieldsForm.fields.serialize(value, into: &node)
                }
            }
        )
    }
}
