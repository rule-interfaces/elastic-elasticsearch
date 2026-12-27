public import Form

extension Elastic.Elasticsearch {
    public indirect enum IndicesGetFeaturesForm: Hashable, Sendable, Form.Coded {
        case choice(Elastic.Elasticsearch.IndicesGetFeaturesForm.Choice)
        case list([Elastic.Elasticsearch.IndicesGetFeaturesForm.List])
    }
}

extension Elastic.Elasticsearch.IndicesGetFeaturesForm.Choice {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesGetFeaturesForm.List {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesGetFeaturesForm {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Elastic.Elasticsearch.IndicesGetFeaturesForm.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(Elastic.Elasticsearch.IndicesGetFeaturesForm.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.IndicesGetFeaturesForm.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Elastic.Elasticsearch.IndicesGetFeaturesForm.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesGetFeaturesForm {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aliases
        case mappings
        case settings
    }
}

extension Elastic.Elasticsearch.IndicesGetFeaturesForm {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aliases
        case mappings
        case settings
    }
}
