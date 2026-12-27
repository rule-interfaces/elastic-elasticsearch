import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TermsEnum: TermsEnum.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ request: ElasticElasticsearchContracts8.TermsEnum.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TermsEnum.Reply.Get
            func callAsFunction(
                index: String,
                _ request: ElasticElasticsearchContracts8.TermsEnum.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TermsEnum.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts8.TermsEnum: HTTP.Interface {}

extension ElasticElasticsearchContracts8.TermsEnum.Get: HTTP.Operation {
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
        "_terms_enum"
        HTTP.Body.json(ElasticElasticsearchContracts8.TermsEnum.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts8.TermsEnum.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_terms_enum"
        HTTP.Body.json(ElasticElasticsearchContracts8.TermsEnum.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts8.TermsEnum {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts8.TermsEnum.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var size: Int64?
        public var timeout: Elastic.Elasticsearch.Duration?
        public var caseInsensitive: Bool?
        public var indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var string: String?
        public var searchAfter: String?

        public init(
            field: String,
            size: Int64? = nil,
            timeout: Elastic.Elasticsearch.Duration? = nil,
            caseInsensitive: Bool? = nil,
            indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            string: String? = nil,
            searchAfter: String? = nil
        ) {
            self.field = field
            self.size = size
            self.timeout = timeout
            self.caseInsensitive = caseInsensitive
            self.indexFilter = indexFilter
            self.string = string
            self.searchAfter = searchAfter
        }
    }
}

extension ElasticElasticsearchContracts8.TermsEnum.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var size: Int64?
        public var timeout: Elastic.Elasticsearch.Duration?
        public var caseInsensitive: Bool?
        public var indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var string: String?
        public var searchAfter: String?

        public init(
            field: String,
            size: Int64? = nil,
            timeout: Elastic.Elasticsearch.Duration? = nil,
            caseInsensitive: Bool? = nil,
            indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            string: String? = nil,
            searchAfter: String? = nil
        ) {
            self.field = field
            self.size = size
            self.timeout = timeout
            self.caseInsensitive = caseInsensitive
            self.indexFilter = indexFilter
            self.string = string
            self.searchAfter = searchAfter
        }
    }
}

extension ElasticElasticsearchContracts8.TermsEnum {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.TermsEnum.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var terms: [String]
        public var complete: Bool

        public init(shards: Elastic.Elasticsearch.ShardStatistics, terms: [String], complete: Bool) {
            self.shards = shards
            self.terms = terms
            self.complete = complete
        }
    }
}

extension ElasticElasticsearchContracts8.TermsEnum.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var terms: [String]
        public var complete: Bool

        public init(shards: Elastic.Elasticsearch.ShardStatistics, terms: [String], complete: Bool) {
            self.shards = shards
            self.terms = terms
            self.complete = complete
        }
    }
}
