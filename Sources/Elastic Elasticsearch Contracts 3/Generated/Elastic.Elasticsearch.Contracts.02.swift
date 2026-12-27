public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analyze: Analyze.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts3.Analyze.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts3.Analyze.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Analyze.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts3.Analyze.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Analyze.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_analyze"
        HTTP.Query.form(ElasticElasticsearchContracts3.Analyze.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Analyze.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Analyze.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_analyze"
        HTTP.Query.form(ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Analyze.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_analyze"
        HTTP.Query.form(ElasticElasticsearchContracts3.Analyze.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Analyze.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts3.Analyze.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_analyze"
        HTTP.Query.form(ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts3.Analyze {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Analyze.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var index: String?

        public init(index: String? = nil) {
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var analyzer: String?
        public var attributes: [String]?
        public var charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]?
        public var explain: Bool?
        public var field: String?
        public var filter: [Elastic.Elasticsearch.AnalysisTokenFilter]?
        public var normalizer: String?
        public var text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze?
        public var tokenizer: Elastic.Elasticsearch.AnalysisTokenizer?

        public init(
            analyzer: String? = nil,
            attributes: [String]? = nil,
            charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]? = nil,
            explain: Bool? = nil,
            field: String? = nil,
            filter: [Elastic.Elasticsearch.AnalysisTokenFilter]? = nil,
            normalizer: String? = nil,
            text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze? = nil,
            tokenizer: Elastic.Elasticsearch.AnalysisTokenizer? = nil
        ) {
            self.analyzer = analyzer
            self.attributes = attributes
            self.charFilter = charFilter
            self.explain = explain
            self.field = field
            self.filter = filter
            self.normalizer = normalizer
            self.text = text
            self.tokenizer = tokenizer
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var index: String?

        public init(index: String? = nil) {
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var analyzer: String?
        public var attributes: [String]?
        public var charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]?
        public var explain: Bool?
        public var field: String?
        public var filter: [Elastic.Elasticsearch.AnalysisTokenFilter]?
        public var normalizer: String?
        public var text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze?
        public var tokenizer: Elastic.Elasticsearch.AnalysisTokenizer?

        public init(
            analyzer: String? = nil,
            attributes: [String]? = nil,
            charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]? = nil,
            explain: Bool? = nil,
            field: String? = nil,
            filter: [Elastic.Elasticsearch.AnalysisTokenFilter]? = nil,
            normalizer: String? = nil,
            text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze? = nil,
            tokenizer: Elastic.Elasticsearch.AnalysisTokenizer? = nil
        ) {
            self.analyzer = analyzer
            self.attributes = attributes
            self.charFilter = charFilter
            self.explain = explain
            self.field = field
            self.filter = filter
            self.normalizer = normalizer
            self.text = text
            self.tokenizer = tokenizer
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var index: String?

        public init(index: String? = nil) {
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var analyzer: String?
        public var attributes: [String]?
        public var charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]?
        public var explain: Bool?
        public var field: String?
        public var filter: [Elastic.Elasticsearch.AnalysisTokenFilter]?
        public var normalizer: String?
        public var text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze?
        public var tokenizer: Elastic.Elasticsearch.AnalysisTokenizer?

        public init(
            analyzer: String? = nil,
            attributes: [String]? = nil,
            charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]? = nil,
            explain: Bool? = nil,
            field: String? = nil,
            filter: [Elastic.Elasticsearch.AnalysisTokenFilter]? = nil,
            normalizer: String? = nil,
            text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze? = nil,
            tokenizer: Elastic.Elasticsearch.AnalysisTokenizer? = nil
        ) {
            self.analyzer = analyzer
            self.attributes = attributes
            self.charFilter = charFilter
            self.explain = explain
            self.field = field
            self.filter = filter
            self.normalizer = normalizer
            self.text = text
            self.tokenizer = tokenizer
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var index: String?

        public init(index: String? = nil) {
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var analyzer: String?
        public var attributes: [String]?
        public var charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]?
        public var explain: Bool?
        public var field: String?
        public var filter: [Elastic.Elasticsearch.AnalysisTokenFilter]?
        public var normalizer: String?
        public var text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze?
        public var tokenizer: Elastic.Elasticsearch.AnalysisTokenizer?

        public init(
            analyzer: String? = nil,
            attributes: [String]? = nil,
            charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]? = nil,
            explain: Bool? = nil,
            field: String? = nil,
            filter: [Elastic.Elasticsearch.AnalysisTokenFilter]? = nil,
            normalizer: String? = nil,
            text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze? = nil,
            tokenizer: Elastic.Elasticsearch.AnalysisTokenizer? = nil
        ) {
            self.analyzer = analyzer
            self.attributes = attributes
            self.charFilter = charFilter
            self.explain = explain
            self.field = field
            self.filter = filter
            self.normalizer = normalizer
            self.text = text
            self.tokenizer = tokenizer
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Analyze.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var detail: Elastic.Elasticsearch.IndicesAnalyzeAnalyzeDetail?
        public var tokens: [Elastic.Elasticsearch.IndicesAnalyzeAnalyzeToken]?

        public init(detail: Elastic.Elasticsearch.IndicesAnalyzeAnalyzeDetail? = nil, tokens: [Elastic.Elasticsearch.IndicesAnalyzeAnalyzeToken]? = nil) {
            self.detail = detail
            self.tokens = tokens
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var detail: Elastic.Elasticsearch.IndicesAnalyzeAnalyzeDetail?
        public var tokens: [Elastic.Elasticsearch.IndicesAnalyzeAnalyzeToken]?

        public init(detail: Elastic.Elasticsearch.IndicesAnalyzeAnalyzeDetail? = nil, tokens: [Elastic.Elasticsearch.IndicesAnalyzeAnalyzeToken]? = nil) {
            self.detail = detail
            self.tokens = tokens
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var detail: Elastic.Elasticsearch.IndicesAnalyzeAnalyzeDetail?
        public var tokens: [Elastic.Elasticsearch.IndicesAnalyzeAnalyzeToken]?

        public init(detail: Elastic.Elasticsearch.IndicesAnalyzeAnalyzeDetail? = nil, tokens: [Elastic.Elasticsearch.IndicesAnalyzeAnalyzeToken]? = nil) {
            self.detail = detail
            self.tokens = tokens
        }
    }
}

extension ElasticElasticsearchContracts3.Analyze.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var detail: Elastic.Elasticsearch.IndicesAnalyzeAnalyzeDetail?
        public var tokens: [Elastic.Elasticsearch.IndicesAnalyzeAnalyzeToken]?

        public init(detail: Elastic.Elasticsearch.IndicesAnalyzeAnalyzeDetail? = nil, tokens: [Elastic.Elasticsearch.IndicesAnalyzeAnalyzeToken]? = nil) {
            self.detail = detail
            self.tokens = tokens
        }
    }
}
