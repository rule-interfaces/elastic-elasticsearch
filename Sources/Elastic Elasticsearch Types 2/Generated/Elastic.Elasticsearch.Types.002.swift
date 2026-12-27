public import Elastic_Elasticsearch_Types_1
public import Form

extension Elastic.Elasticsearch {
    public indirect enum SearchTrackHitsForm: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case integer(Int64)
        case other(String)
    }
}

extension Elastic.Elasticsearch.SearchTrackHitsForm {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Bool.fields, node) { return .flag(value) }
                if let value = Elastic.Elasticsearch.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}
