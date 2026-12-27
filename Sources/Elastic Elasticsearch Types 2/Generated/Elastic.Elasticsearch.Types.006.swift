public import Elastic_Elasticsearch_Types_1
public import Form

extension Elastic.Elasticsearch {
    public indirect enum TypesWaitForActiveShardsForm: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case choice(Elastic.Elasticsearch.TypesWaitForActiveShardsForm.Choice)
        case other(String)
    }
}

extension Elastic.Elasticsearch.TypesWaitForActiveShardsForm.Choice {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.TypesWaitForActiveShardsForm {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Int64.fields, node) { return .integer(value) }
                if let value = Elastic.Elasticsearch.read(Elastic.Elasticsearch.TypesWaitForActiveShardsForm.Choice.fields, node) { return .choice(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .choice(let value): try Elastic.Elasticsearch.TypesWaitForActiveShardsForm.Choice.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.TypesWaitForActiveShardsForm {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case indexSetting = "index-setting"
    }
}
