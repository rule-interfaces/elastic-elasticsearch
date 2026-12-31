public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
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
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts7.Security.Query.User.Request.GetQuery,
                _ request: ElasticElasticsearchContracts7.Security.Query.User.Request.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.User.Reply.Get
            func create(
                _ query: ElasticElasticsearchContracts7.Security.Query.User.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts7.Security.Query.User.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.User.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.User: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Query.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/_query/user"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Query.User.Request.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Query.User.Request.Get.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Query.User.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/_query/user"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Query.User.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Query.User.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Query.User {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Query.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var withProfileUid: Bool?

        public init(withProfileUid: Bool? = nil) {
            self.withProfileUid = withProfileUid
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.SecurityQueryUserUserQueryContainer?
        public var from: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        public var size: Int64?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?

        public init(
            query: Elastic.Elasticsearch.SecurityQueryUserUserQueryContainer? = nil,
            from: Int64? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            size: Int64? = nil,
            searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
        ) {
            self.query = query
            self.from = from
            self.sort = sort
            self.size = size
            self.searchAfter = searchAfter
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var withProfileUid: Bool?

        public init(withProfileUid: Bool? = nil) {
            self.withProfileUid = withProfileUid
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.SecurityQueryUserUserQueryContainer?
        public var from: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        public var size: Int64?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?

        public init(
            query: Elastic.Elasticsearch.SecurityQueryUserUserQueryContainer? = nil,
            from: Int64? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            size: Int64? = nil,
            searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
        ) {
            self.query = query
            self.from = from
            self.sort = sort
            self.size = size
            self.searchAfter = searchAfter
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.User {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Query.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var count: Int64
        public var users: [Elastic.Elasticsearch.SecurityQueryUserQueryUser]

        public init(total: Int64, count: Int64, users: [Elastic.Elasticsearch.SecurityQueryUserQueryUser]) {
            self.total = total
            self.count = count
            self.users = users
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var count: Int64
        public var users: [Elastic.Elasticsearch.SecurityQueryUserQueryUser]

        public init(total: Int64, count: Int64, users: [Elastic.Elasticsearch.SecurityQueryUserQueryUser]) {
            self.total = total
            self.count = count
            self.users = users
        }
    }
}
