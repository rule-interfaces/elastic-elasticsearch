public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKey: ApiKey.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.GetQuery,
                _ request: ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.ApiKey.Reply.Get
            func create(
                _ query: ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.ApiKey.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/_query/api_key"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.Get.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/_query/api_key"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var withLimitedBy: Bool?
        public var withProfileUid: Bool?
        public var typedKeys: Bool?

        public init(withLimitedBy: Bool? = nil, withProfileUid: Bool? = nil, typedKeys: Bool? = nil) {
            self.withLimitedBy = withLimitedBy
            self.withProfileUid = withProfileUid
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregationContainer]?
        public var query: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyQueryContainer?
        public var from: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        public var size: Int64?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?

        public init(
            aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregationContainer]? = nil,
            query: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyQueryContainer? = nil,
            from: Int64? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            size: Int64? = nil,
            searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
        ) {
            self.aggregations = aggregations
            self.query = query
            self.from = from
            self.sort = sort
            self.size = size
            self.searchAfter = searchAfter
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var withLimitedBy: Bool?
        public var withProfileUid: Bool?
        public var typedKeys: Bool?

        public init(withLimitedBy: Bool? = nil, withProfileUid: Bool? = nil, typedKeys: Bool? = nil) {
            self.withLimitedBy = withLimitedBy
            self.withProfileUid = withProfileUid
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregationContainer]?
        public var query: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyQueryContainer?
        public var from: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        public var size: Int64?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?

        public init(
            aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregationContainer]? = nil,
            query: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyQueryContainer? = nil,
            from: Int64? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            size: Int64? = nil,
            searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
        ) {
            self.aggregations = aggregations
            self.query = query
            self.from = from
            self.sort = sort
            self.size = size
            self.searchAfter = searchAfter
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var count: Int64
        public var apiKeys: [Elastic.Elasticsearch.SecurityApiKey]
        public var aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregate]?

        public init(total: Int64, count: Int64, apiKeys: [Elastic.Elasticsearch.SecurityApiKey], aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregate]? = nil) {
            self.total = total
            self.count = count
            self.apiKeys = apiKeys
            self.aggregations = aggregations
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.ApiKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var count: Int64
        public var apiKeys: [Elastic.Elasticsearch.SecurityApiKey]
        public var aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregate]?

        public init(total: Int64, count: Int64, apiKeys: [Elastic.Elasticsearch.SecurityApiKey], aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregate]? = nil) {
            self.total = total
            self.count = count
            self.apiKeys = apiKeys
            self.aggregations = aggregations
        }
    }
}
