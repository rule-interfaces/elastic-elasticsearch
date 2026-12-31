public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts8.Watcher.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watches: Watches.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: ElasticElasticsearchContracts8.Watcher.Query.Watches.Request.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Query.Watches.Reply.Get
            func create(
                _ request: ElasticElasticsearchContracts8.Watcher.Query.Watches.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Query.Watches.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Query.Watches: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Watcher.Query.Watches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_watcher/_query/watches"
        HTTP.Body.json(ElasticElasticsearchContracts8.Watcher.Query.Watches.Request.Get.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Query.Watches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_watcher/_query/watches"
        HTTP.Body.json(ElasticElasticsearchContracts8.Watcher.Query.Watches.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Query.Watches {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.Watcher.Query.Watches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var from: Int64?
        public var size: Int64?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var sort: Elastic.Elasticsearch.Sort?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?

        public init(
            from: Int64? = nil,
            size: Int64? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
        ) {
            self.from = from
            self.size = size
            self.query = query
            self.sort = sort
            self.searchAfter = searchAfter
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Query.Watches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: Int64?
        public var size: Int64?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var sort: Elastic.Elasticsearch.Sort?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?

        public init(
            from: Int64? = nil,
            size: Int64? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
        ) {
            self.from = from
            self.size = size
            self.query = query
            self.sort = sort
            self.searchAfter = searchAfter
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Query.Watches {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Watcher.Query.Watches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var watches: [Elastic.Elasticsearch.WatcherQueryWatch]

        public init(count: Int64, watches: [Elastic.Elasticsearch.WatcherQueryWatch]) {
            self.count = count
            self.watches = watches
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Query.Watches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var watches: [Elastic.Elasticsearch.WatcherQueryWatch]

        public init(count: Int64, watches: [Elastic.Elasticsearch.WatcherQueryWatch]) {
            self.count = count
            self.watches = watches
        }
    }
}
