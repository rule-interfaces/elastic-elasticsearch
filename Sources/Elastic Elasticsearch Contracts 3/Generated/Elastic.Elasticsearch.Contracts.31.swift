public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
import JSON

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FieldUsageStats: FieldUsageStats.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.FieldUsageStats.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesFieldUsageStatsFieldsUsageBody
        }
    }
}

extension ElasticElasticsearchContracts3.FieldUsageStats: HTTP.Interface {}

extension ElasticElasticsearchContracts3.FieldUsageStats.Get: HTTP.Operation {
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
        "_field_usage_stats"
        HTTP.Query.form(ElasticElasticsearchContracts3.FieldUsageStats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.FieldUsageStats {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.FieldUsageStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var fields: Elastic.Elasticsearch.FieldsForm?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, fields: Elastic.Elasticsearch.FieldsForm? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.fields = fields
        }
    }
}
