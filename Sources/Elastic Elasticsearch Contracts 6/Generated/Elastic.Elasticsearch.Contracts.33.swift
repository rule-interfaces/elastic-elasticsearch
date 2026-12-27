import Coder_Macros
public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RollupSearch: RollupSearch.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts6.RollupSearch.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts6.RollupSearch.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RollupSearch.Reply.Get
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts6.RollupSearch.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts6.RollupSearch.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RollupSearch.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts6.RollupSearch: HTTP.Interface {}

extension ElasticElasticsearchContracts6.RollupSearch.Get: HTTP.Operation {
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
        "_rollup_search"
        HTTP.Query.form(ElasticElasticsearchContracts6.RollupSearch.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.RollupSearch.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts6.RollupSearch.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_rollup_search"
        HTTP.Query.form(ElasticElasticsearchContracts6.RollupSearch.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.RollupSearch.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts6.RollupSearch {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.RollupSearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(restTotalHitsAsInt: Bool? = nil, typedKeys: Bool? = nil) {
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts6.RollupSearch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var size: Int64?

        public init(
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            size: Int64? = nil
        ) {
            self.aggregations = aggregations
            self.query = query
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts6.RollupSearch.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(restTotalHitsAsInt: Bool? = nil, typedKeys: Bool? = nil) {
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts6.RollupSearch.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var size: Int64?

        public init(
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            size: Int64? = nil
        ) {
            self.aggregations = aggregations
            self.query = query
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts6.RollupSearch {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.RollupSearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var took: Int64
        public var timedOut: Bool
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var hits: Elastic.Elasticsearch.SearchHitsMetadata
        public var terminatedEarly: Bool?
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]?

        public init(
            took: Int64,
            timedOut: Bool,
            shards: Elastic.Elasticsearch.ShardStatistics,
            hits: Elastic.Elasticsearch.SearchHitsMetadata,
            terminatedEarly: Bool? = nil,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]? = nil
        ) {
            self.took = took
            self.timedOut = timedOut
            self.shards = shards
            self.hits = hits
            self.terminatedEarly = terminatedEarly
            self.aggregations = aggregations
        }
    }
}

extension ElasticElasticsearchContracts6.RollupSearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var took: Int64
        public var timedOut: Bool
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var hits: Elastic.Elasticsearch.SearchHitsMetadata
        public var terminatedEarly: Bool?
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]?

        public init(
            took: Int64,
            timedOut: Bool,
            shards: Elastic.Elasticsearch.ShardStatistics,
            hits: Elastic.Elasticsearch.SearchHitsMetadata,
            terminatedEarly: Bool? = nil,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregate]? = nil
        ) {
            self.took = took
            self.timedOut = timedOut
            self.shards = shards
            self.hits = hits
            self.terminatedEarly = terminatedEarly
            self.aggregations = aggregations
        }
    }
}
