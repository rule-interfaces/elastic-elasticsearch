public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts6.Application.SearchApplication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
            func callAsFunction(
                name: String,
                _ query: ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Search: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_application/search_application"
        \.name
        "_search"
        HTTP.Query.form(ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_application/search_application"
        \.name
        "_search"
        HTTP.Query.form(ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Search {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var typedKeys: Bool?

        public init(typedKeys: Bool? = nil) {
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var params: [String: JSON]?

        public init(params: [String: JSON]? = nil) {
            self.params = params
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var typedKeys: Bool?

        public init(typedKeys: Bool? = nil) {
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var params: [String: JSON]?

        public init(params: [String: JSON]? = nil) {
            self.params = params
        }
    }
}
