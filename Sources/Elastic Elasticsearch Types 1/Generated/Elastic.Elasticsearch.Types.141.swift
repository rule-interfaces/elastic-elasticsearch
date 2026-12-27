public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum GraphVertexInclude: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.GraphVertexInclude.Full)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.GraphVertexInclude {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["term"]) { return .full(try Elastic.Elasticsearch.GraphVertexInclude.Full.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.GraphVertexInclude.Full.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.GraphVertexInclude {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var term: String
        public var boost: Double?

        public init(term: String, boost: Double? = nil) {
            self.term = term
            self.boost = boost
        }
    }
}
