public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchCompletionSuggest: Hashable, Sendable, JSON.Coded {
        public var length: Int64
        public var offset: Int64
        public var text: String
        public var options: Elastic.Elasticsearch.SearchCompletionSuggest.Options

        public init(length: Int64, offset: Int64, text: String, options: Elastic.Elasticsearch.SearchCompletionSuggest.Options) {
            self.length = length
            self.offset = offset
            self.text = text
            self.options = options
        }
    }
}

extension Elastic.Elasticsearch.SearchCompletionSuggest.Options {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["text"]) {
                    return .searchCompletionSuggestOption(try Elastic.Elasticsearch.SearchCompletionSuggestOption.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.SearchCompletionSuggestOption.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchCompletionSuggestOption(let value): try Elastic.Elasticsearch.SearchCompletionSuggestOption.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.SearchCompletionSuggestOption.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchCompletionSuggest {
    public enum Options: Hashable, Sendable, JSON.Coded {
        indirect case searchCompletionSuggestOption(Elastic.Elasticsearch.SearchCompletionSuggestOption)
        indirect case list([Elastic.Elasticsearch.SearchCompletionSuggestOption])
        case other(JSON)
    }
}
