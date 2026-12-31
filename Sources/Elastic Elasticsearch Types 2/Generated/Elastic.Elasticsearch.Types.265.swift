public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisElisionTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisElisionTokenFilter.TypeValue
        public var version: String?
        public var articles: Elastic.Elasticsearch.AnalysisElisionTokenFilter.Articles?
        public var articlesPath: String?
        public var articlesCase: Elastic.Elasticsearch.Stringifiedboolean?

        public init(
            version: String? = nil,
            articles: Elastic.Elasticsearch.AnalysisElisionTokenFilter.Articles? = nil,
            articlesPath: String? = nil,
            articlesCase: Elastic.Elasticsearch.Stringifiedboolean? = nil
        ) {
            self.version = version
            self.articles = articles
            self.articlesPath = articlesPath
            self.articlesCase = articlesCase
            self.type = .elision
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisElisionTokenFilter.TypeValue,
            version: String?,
            articles: Elastic.Elasticsearch.AnalysisElisionTokenFilter.Articles?,
            articlesPath: String?,
            articlesCase: Elastic.Elasticsearch.Stringifiedboolean?
        ) {
            self.type = type
            self.version = version
            self.articles = articles
            self.articlesPath = articlesPath
            self.articlesCase = articlesCase
        }
    }
}

extension Elastic.Elasticsearch.AnalysisElisionTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisElisionTokenFilter.Articles {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AnalysisElisionTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elision
    }
}

extension Elastic.Elasticsearch.AnalysisElisionTokenFilter {
    public enum Articles: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
