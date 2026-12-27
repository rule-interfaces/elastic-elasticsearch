public import Form
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcknowledgedResponseBase: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool

        public init(acknowledged: Bool) {
            self.acknowledged = acknowledged
        }
    }
}

extension Elastic.Elasticsearch {
    public indirect enum FieldsForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension Elastic.Elasticsearch.FieldsForm {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}
