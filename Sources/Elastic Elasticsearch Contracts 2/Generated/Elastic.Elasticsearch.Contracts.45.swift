public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts2.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct View: View.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.View.Reply.GetName
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts2.Query.View.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts2.Query.View.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(name: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.View.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.Query.View: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Query.View.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query/view"
        \.name
    }
}

extension ElasticElasticsearchContracts2.Query.View.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_query/view"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Query.View.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Query.View.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Query.View.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_query/view"
        \.name
    }
}

extension ElasticElasticsearchContracts2.Query.View.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query/view"
    }
}

extension ElasticElasticsearchContracts2.Query.View {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Query.View.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var validate: Bool?

        public init(validate: Bool? = nil) {
            self.validate = validate
        }
    }
}

extension ElasticElasticsearchContracts2.Query.View.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var description: String?

        public init(query: String, description: String? = nil) {
            self.query = query
            self.description = description
        }
    }
}

extension ElasticElasticsearchContracts2.Query.View {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Query.View.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        public var views: [Elastic.Elasticsearch.EsqlESQLView]

        public init(views: [Elastic.Elasticsearch.EsqlESQLView]) {
            self.views = views
        }
    }
}

extension ElasticElasticsearchContracts2.Query.View.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var views: [Elastic.Elasticsearch.EsqlESQLView]

        public init(views: [Elastic.Elasticsearch.EsqlESQLView]) {
            self.views = views
        }
    }
}
