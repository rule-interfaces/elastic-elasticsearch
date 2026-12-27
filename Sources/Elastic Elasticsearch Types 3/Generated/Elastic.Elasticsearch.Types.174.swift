public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTermSuggest: Hashable, Sendable, JSON.Coded {
        public var length: Int64
        public var offset: Int64
        public var text: String
        public var options: Elastic.Elasticsearch.SearchTermSuggest.Options

        public init(length: Int64, offset: Int64, text: String, options: Elastic.Elasticsearch.SearchTermSuggest.Options) {
            self.length = length
            self.offset = offset
            self.text = text
            self.options = options
        }
    }
}

extension Elastic.Elasticsearch.SearchTermSuggest.Options {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["text", "score", "freq"]) {
                    return .searchTermSuggestOption(try Elastic.Elasticsearch.SearchTermSuggestOption.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.SearchTermSuggestOption.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchTermSuggestOption(let value): try Elastic.Elasticsearch.SearchTermSuggestOption.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.SearchTermSuggestOption.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchTermSuggest {
    public enum Options: Hashable, Sendable, JSON.Coded {
        indirect case searchTermSuggestOption(Elastic.Elasticsearch.SearchTermSuggestOption)
        indirect case list([Elastic.Elasticsearch.SearchTermSuggestOption])
        case other(JSON)
    }
}
