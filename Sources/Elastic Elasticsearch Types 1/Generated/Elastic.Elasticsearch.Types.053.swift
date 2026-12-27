public import Form

extension Elastic.Elasticsearch {
    public indirect enum ClusterHealthWaitForNodesForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case integer(Int64)
        case other(String)
    }
}

extension Elastic.Elasticsearch.ClusterHealthWaitForNodesForm {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Int64.fields, node) { return .integer(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}
