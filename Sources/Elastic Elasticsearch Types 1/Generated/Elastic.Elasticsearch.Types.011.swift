public import Form

extension Elastic.Elasticsearch {
    public indirect enum CatTypesCatCircuitBreakerColumnsForm: Hashable, Sendable, Form.Coded {
        case any(String)
        case list([String])
    }
}

extension Elastic.Elasticsearch.CatTypesCatCircuitBreakerColumnsForm {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .any(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .any(let value): try String.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                }
            }
        )
    }
}
