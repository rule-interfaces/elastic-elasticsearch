public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts5.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Filters: Filters.Interface, Sendable {
        public protocol Interface {
            func get(
                filterId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Filters.Request.GetFilterIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Filters.Reply.GetFilterId
            func replace(
                filterId: String,
                _ request: ElasticElasticsearchContracts5.Ml.Filters.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Filters.Reply.Replace
            func delete(filterId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts5.Ml.Filters.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Filters.Reply.GetQuery
            func update(
                filterId: String,
                _ request: ElasticElasticsearchContracts5.Ml.Filters.Request.Update
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Filters.Reply.Update
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.Filters.GetFilterId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/filters"
        \.filterId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Filters.Request.GetFilterIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/filters"
        \.filterId
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Filters.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/filters"
        \.filterId
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/filters"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Filters.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/filters"
        \.filterId
        "_update"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Filters.Request.Update.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.Filters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFilterIdQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?

        public init(from: Int64? = nil, size: Int64? = nil) {
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var items: [String]?

        public init(description: String? = nil, items: [String]? = nil) {
            self.description = description
            self.items = items
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?

        public init(from: Int64? = nil, size: Int64? = nil) {
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var addItems: [String]?
        public var description: String?
        public var removeItems: [String]?

        public init(addItems: [String]? = nil, description: String? = nil, removeItems: [String]? = nil) {
            self.addItems = addItems
            self.description = description
            self.removeItems = removeItems
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.Filters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFilterId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var filters: [Elastic.Elasticsearch.MlFilter]

        public init(count: Int64, filters: [Elastic.Elasticsearch.MlFilter]) {
            self.count = count
            self.filters = filters
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var filterId: String
        public var items: [String]

        public init(description: String, filterId: String, items: [String]) {
            self.description = description
            self.filterId = filterId
            self.items = items
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var filters: [Elastic.Elasticsearch.MlFilter]

        public init(count: Int64, filters: [Elastic.Elasticsearch.MlFilter]) {
            self.count = count
            self.filters = filters
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Filters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var filterId: String
        public var items: [String]

        public init(description: String, filterId: String, items: [String]) {
            self.description = description
            self.filterId = filterId
            self.items = items
        }
    }
}
