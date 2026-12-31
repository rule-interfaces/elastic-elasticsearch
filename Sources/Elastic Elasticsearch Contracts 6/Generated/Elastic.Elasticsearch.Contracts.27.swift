public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RankEval: RankEval.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval: HTTP.Interface {}

extension ElasticElasticsearchContracts6.RankEval.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_rank_eval"
        HTTP.Query.form(ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.RankEval.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_rank_eval"
        HTTP.Query.form(ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts6.RankEval.GetIndex: HTTP.Operation {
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
        "_rank_eval"
        HTTP.Query.form(ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts6.RankEval.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_rank_eval"
        HTTP.Query.form(ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts6.RankEval {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery2.SearchType?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery2.SearchType? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.searchType = searchType
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem]
        public var metric: Elastic.Elasticsearch.RankEvalRankEvalMetric?
        public var templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]?

        public init(
            requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem],
            metric: Elastic.Elasticsearch.RankEvalRankEvalMetric? = nil,
            templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]? = nil
        ) {
            self.requests = requests
            self.metric = metric
            self.templates = templates
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery2.SearchType?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery2.SearchType? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.searchType = searchType
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem]
        public var metric: Elastic.Elasticsearch.RankEvalRankEvalMetric?
        public var templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]?

        public init(
            requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem],
            metric: Elastic.Elasticsearch.RankEvalRankEvalMetric? = nil,
            templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]? = nil
        ) {
            self.requests = requests
            self.metric = metric
            self.templates = templates
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndexQuery.SearchType?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndexQuery.SearchType? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.searchType = searchType
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem]
        public var metric: Elastic.Elasticsearch.RankEvalRankEvalMetric?
        public var templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]?

        public init(
            requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem],
            metric: Elastic.Elasticsearch.RankEvalRankEvalMetric? = nil,
            templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]? = nil
        ) {
            self.requests = requests
            self.metric = metric
            self.templates = templates
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndexQuery.SearchType?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndexQuery.SearchType? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.searchType = searchType
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem]
        public var metric: Elastic.Elasticsearch.RankEvalRankEvalMetric?
        public var templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]?

        public init(
            requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem],
            metric: Elastic.Elasticsearch.RankEvalRankEvalMetric? = nil,
            templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]? = nil
        ) {
            self.requests = requests
            self.metric = metric
            self.templates = templates
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.RankEval.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var metricScore: Double
        public var details: [String: Elastic.Elasticsearch.RankEvalRankEvalMetricDetail]
        public var failures: [String: JSON]

        public init(metricScore: Double, details: [String: Elastic.Elasticsearch.RankEvalRankEvalMetricDetail], failures: [String: JSON]) {
            self.metricScore = metricScore
            self.details = details
            self.failures = failures
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var metricScore: Double
        public var details: [String: Elastic.Elasticsearch.RankEvalRankEvalMetricDetail]
        public var failures: [String: JSON]

        public init(metricScore: Double, details: [String: Elastic.Elasticsearch.RankEvalRankEvalMetricDetail], failures: [String: JSON]) {
            self.metricScore = metricScore
            self.details = details
            self.failures = failures
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var metricScore: Double
        public var details: [String: Elastic.Elasticsearch.RankEvalRankEvalMetricDetail]
        public var failures: [String: JSON]

        public init(metricScore: Double, details: [String: Elastic.Elasticsearch.RankEvalRankEvalMetricDetail], failures: [String: JSON]) {
            self.metricScore = metricScore
            self.details = details
            self.failures = failures
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var metricScore: Double
        public var details: [String: Elastic.Elasticsearch.RankEvalRankEvalMetricDetail]
        public var failures: [String: JSON]

        public init(metricScore: Double, details: [String: Elastic.Elasticsearch.RankEvalRankEvalMetricDetail], failures: [String: JSON]) {
            self.metricScore = metricScore
            self.details = details
            self.failures = failures
        }
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery2.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery2 {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery2.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery2 {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}
