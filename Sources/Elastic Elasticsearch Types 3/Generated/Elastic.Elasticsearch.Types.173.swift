public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPhraseSuggest: Hashable, Sendable, JSON.Coded {
        public var length: Int64
        public var offset: Int64
        public var text: String
        public var options: Elastic.Elasticsearch.SearchPhraseSuggest.Options

        public init(length: Int64, offset: Int64, text: String, options: Elastic.Elasticsearch.SearchPhraseSuggest.Options) {
            self.length = length
            self.offset = offset
            self.text = text
            self.options = options
        }
    }
}

extension Elastic.Elasticsearch.SearchPhraseSuggest.Options {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["text", "score"]) {
                    return .searchPhraseSuggestOption(try Elastic.Elasticsearch.SearchPhraseSuggestOption.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.SearchPhraseSuggestOption.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchPhraseSuggestOption(let value): try Elastic.Elasticsearch.SearchPhraseSuggestOption.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.SearchPhraseSuggestOption.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchPhraseSuggest {
    public enum Options: Hashable, Sendable, JSON.Coded {
        indirect case searchPhraseSuggestOption(Elastic.Elasticsearch.SearchPhraseSuggestOption)
        indirect case list([Elastic.Elasticsearch.SearchPhraseSuggestOption])
        case other(JSON)
    }
}
