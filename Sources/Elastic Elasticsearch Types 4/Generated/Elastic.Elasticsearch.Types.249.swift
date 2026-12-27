public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchCompletionSuggester: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var analyzer: String?
        public var size: Int64?
        public var contexts: [String: Elastic.Elasticsearch.SearchCompletionSuggester.Contexts]?
        public var fuzzy: Elastic.Elasticsearch.SearchSuggestFuzziness?
        public var regex: Elastic.Elasticsearch.SearchRegexOptions?
        public var skipDuplicates: Bool?

        public init(
            field: String,
            analyzer: String? = nil,
            size: Int64? = nil,
            contexts: [String: Elastic.Elasticsearch.SearchCompletionSuggester.Contexts]? = nil,
            fuzzy: Elastic.Elasticsearch.SearchSuggestFuzziness? = nil,
            regex: Elastic.Elasticsearch.SearchRegexOptions? = nil,
            skipDuplicates: Bool? = nil
        ) {
            self.field = field
            self.analyzer = analyzer
            self.size = size
            self.contexts = contexts
            self.fuzzy = fuzzy
            self.regex = regex
            self.skipDuplicates = skipDuplicates
        }
    }
}

extension Elastic.Elasticsearch.SearchCompletionSuggester.Contexts {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject || json.isString || json.isArray { return .any(try Elastic.Elasticsearch.SearchCompletionContext.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.SearchCompletionContext.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.SearchCompletionContext.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.SearchCompletionContext.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchCompletionSuggester {
    public enum Contexts: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.SearchCompletionContext)
        indirect case list([Elastic.Elasticsearch.SearchCompletionContext])
        case other(JSON)
    }
}
