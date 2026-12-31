public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts1.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scroll: Scroll.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
            func callAsFunction(
                _ query: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
            func delete(
                _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.DeleteRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Scroll.Reply.DeleteRequest
            func get(
                scrollId: String,
                _ query: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetScrollIdQuery,
                _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetScrollId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
            func callAsFunction(
                scrollId: String,
                _ query: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionScrollIdQuery,
                _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionScrollId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
            func delete(
                scrollId: String,
                _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.DeleteScrollId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Scroll.Reply.DeleteScrollId
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Search.Scroll.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_search/scroll"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_search/scroll"
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.DeleteRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_search/scroll"
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.DeleteRequest.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.GetScrollId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_search/scroll"
        \.scrollId
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetScrollIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetScrollId.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.ScrollId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_search/scroll"
        \.scrollId
        HTTP.Query.form(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionScrollIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionScrollId.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.DeleteScrollId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_search/scroll"
        \.scrollId
        HTTP.Body.json(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.DeleteScrollId.self)
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var scroll: String?
        public var scrollId: String?
        public var restTotalHitsAsInt: Bool?

        public init(scroll: String? = nil, scrollId: String? = nil, restTotalHitsAsInt: Bool? = nil) {
            self.scroll = scroll
            self.scrollId = scrollId
            self.restTotalHitsAsInt = restTotalHitsAsInt
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var scrollId: String
        public var scroll: Elastic.Elasticsearch.Duration?

        public init(scrollId: String, scroll: Elastic.Elasticsearch.Duration? = nil) {
            self.scrollId = scrollId
            self.scroll = scroll
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var scroll: String?
        public var scrollId: String?
        public var restTotalHitsAsInt: Bool?

        public init(scroll: String? = nil, scrollId: String? = nil, restTotalHitsAsInt: Bool? = nil) {
            self.scroll = scroll
            self.scrollId = scrollId
            self.restTotalHitsAsInt = restTotalHitsAsInt
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var scrollId: String
        public var scroll: Elastic.Elasticsearch.Duration?

        public init(scrollId: String, scroll: Elastic.Elasticsearch.Duration? = nil) {
            self.scrollId = scrollId
            self.scroll = scroll
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRequest: Hashable, Sendable, JSON.Coded {
        public var scrollId: Elastic.Elasticsearch.ScrollIds?

        public init(scrollId: Elastic.Elasticsearch.ScrollIds? = nil) {
            self.scrollId = scrollId
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetScrollIdQuery: Hashable, Sendable, Form.Coded {
        public var scroll: String?
        public var scrollId: String?
        public var restTotalHitsAsInt: Bool?

        public init(scroll: String? = nil, scrollId: String? = nil, restTotalHitsAsInt: Bool? = nil) {
            self.scroll = scroll
            self.scrollId = scrollId
            self.restTotalHitsAsInt = restTotalHitsAsInt
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScrollId: Hashable, Sendable, JSON.Coded {
        public var scrollId: String
        public var scroll: Elastic.Elasticsearch.Duration?

        public init(scrollId: String, scroll: Elastic.Elasticsearch.Duration? = nil) {
            self.scrollId = scrollId
            self.scroll = scroll
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionScrollIdQuery: Hashable, Sendable, Form.Coded {
        public var scroll: String?
        public var scrollId: String?
        public var restTotalHitsAsInt: Bool?

        public init(scroll: String? = nil, scrollId: String? = nil, restTotalHitsAsInt: Bool? = nil) {
            self.scroll = scroll
            self.scrollId = scrollId
            self.restTotalHitsAsInt = restTotalHitsAsInt
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionScrollId: Hashable, Sendable, JSON.Coded {
        public var scrollId: String
        public var scroll: Elastic.Elasticsearch.Duration?

        public init(scrollId: String, scroll: Elastic.Elasticsearch.Duration? = nil) {
            self.scrollId = scrollId
            self.scroll = scroll
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteScrollId: Hashable, Sendable, JSON.Coded {
        public var scrollId: Elastic.Elasticsearch.ScrollIds?

        public init(scrollId: Elastic.Elasticsearch.ScrollIds? = nil) {
            self.scrollId = scrollId
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Search.Scroll.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRequest: Hashable, Sendable, JSON.Coded {
        public var succeeded: Bool
        public var numFreed: Int64

        public init(succeeded: Bool, numFreed: Int64) {
            self.succeeded = succeeded
            self.numFreed = numFreed
        }
    }
}

extension ElasticElasticsearchContracts1.Search.Scroll.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteScrollId: Hashable, Sendable, JSON.Coded {
        public var succeeded: Bool
        public var numFreed: Int64

        public init(succeeded: Bool, numFreed: Int64) {
            self.succeeded = succeeded
            self.numFreed = numFreed
        }
    }
}
