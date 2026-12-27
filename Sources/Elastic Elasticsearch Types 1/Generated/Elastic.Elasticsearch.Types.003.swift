public import Form

extension Elastic.Elasticsearch {
    public indirect enum ExpandWildcardsForm: Hashable, Sendable, Form.Coded {
        case choice(Elastic.Elasticsearch.ExpandWildcardsForm.Choice)
        case list([Elastic.Elasticsearch.ExpandWildcardsForm.List])
    }
}

extension Elastic.Elasticsearch.ExpandWildcardsForm.Choice {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ExpandWildcardsForm.List {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.ExpandWildcardsForm {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Elastic.Elasticsearch.ExpandWildcardsForm.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(Elastic.Elasticsearch.ExpandWildcardsForm.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.ExpandWildcardsForm.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Elastic.Elasticsearch.ExpandWildcardsForm.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.ExpandWildcardsForm {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case open
        case closed
        case hidden
        case none
    }
}

extension Elastic.Elasticsearch.ExpandWildcardsForm {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case open
        case closed
        case hidden
        case none
    }
}
