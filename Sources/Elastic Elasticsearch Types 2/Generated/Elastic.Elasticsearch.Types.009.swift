public import Elastic_Elasticsearch_Types_1
public import Form
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retries: Hashable, Sendable, JSON.Coded {
        public var bulk: Int64
        public var search: Int64

        public init(bulk: Int64, search: Int64) {
            self.bulk = bulk
            self.search = search
        }
    }
}

extension Elastic.Elasticsearch {
    public indirect enum NamesForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension Elastic.Elasticsearch.NamesForm {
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
