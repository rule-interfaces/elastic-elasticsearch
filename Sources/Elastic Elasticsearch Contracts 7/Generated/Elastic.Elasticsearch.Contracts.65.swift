import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Sql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Translate: Translate.Interface, Sendable {
        public protocol Interface {
            func get(_ request: ElasticElasticsearchContracts7.Sql.Translate.RequestValues.Get) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Translate.Reply.Get
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Sql.Translate.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Translate.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Translate: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Sql.Translate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_sql/translate"
        HTTP.Body.json(ElasticElasticsearchContracts7.Sql.Translate.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts7.Sql.Translate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_sql/translate"
        HTTP.Body.json(ElasticElasticsearchContracts7.Sql.Translate.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Sql.Translate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Sql.Translate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var fetchSize: Int64?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var timeZone: String?

        public init(query: String, fetchSize: Int64? = nil, filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil, timeZone: String? = nil) {
            self.query = query
            self.fetchSize = fetchSize
            self.filter = filter
            self.timeZone = timeZone
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Translate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var fetchSize: Int64?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var timeZone: String?

        public init(query: String, fetchSize: Int64? = nil, filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil, timeZone: String? = nil) {
            self.query = query
            self.fetchSize = fetchSize
            self.filter = filter
            self.timeZone = timeZone
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Translate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Sql.Translate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var size: Int64?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?
        public var fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var sort: Elastic.Elasticsearch.Sort?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?

        public init(
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            size: Int64? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil,
            fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            trackTotalHits: Elastic.Elasticsearch.SearchTrackHits? = nil
        ) {
            self.aggregations = aggregations
            self.size = size
            self.source = source
            self.fields = fields
            self.query = query
            self.sort = sort
            self.trackTotalHits = trackTotalHits
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Translate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var size: Int64?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?
        public var fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var sort: Elastic.Elasticsearch.Sort?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?

        public init(
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            size: Int64? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil,
            fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            trackTotalHits: Elastic.Elasticsearch.SearchTrackHits? = nil
        ) {
            self.aggregations = aggregations
            self.size = size
            self.source = source
            self.fields = fields
            self.query = query
            self.sort = sort
            self.trackTotalHits = trackTotalHits
        }
    }
}
