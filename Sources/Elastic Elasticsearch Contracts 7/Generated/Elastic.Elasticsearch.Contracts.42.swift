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

extension ElasticElasticsearchContracts7.Security.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Role: Role.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: ElasticElasticsearchContracts7.Security.Query.Role.Request.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.Role.Reply.Get
            func create(
                _ request: ElasticElasticsearchContracts7.Security.Query.Role.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.Role.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.Role: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Query.Role.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/_query/role"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Query.Role.Request.Get.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Query.Role.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/_query/role"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Query.Role.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Query.Role {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Query.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.SecurityQueryRoleRoleQueryContainer?
        public var from: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        public var size: Int64?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?

        public init(
            query: Elastic.Elasticsearch.SecurityQueryRoleRoleQueryContainer? = nil,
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

extension ElasticElasticsearchContracts7.Security.Query.Role.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.SecurityQueryRoleRoleQueryContainer?
        public var from: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        public var size: Int64?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?

        public init(
            query: Elastic.Elasticsearch.SecurityQueryRoleRoleQueryContainer? = nil,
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

extension ElasticElasticsearchContracts7.Security.Query.Role {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Query.Role.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var count: Int64
        public var roles: [Elastic.Elasticsearch.SecurityQueryRoleQueryRole]

        public init(total: Int64, count: Int64, roles: [Elastic.Elasticsearch.SecurityQueryRoleQueryRole]) {
            self.total = total
            self.count = count
            self.roles = roles
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query.Role.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var count: Int64
        public var roles: [Elastic.Elasticsearch.SecurityQueryRoleQueryRole]

        public init(total: Int64, count: Int64, roles: [Elastic.Elasticsearch.SecurityQueryRoleQueryRole]) {
            self.total = total
            self.count = count
            self.roles = roles
        }
    }
}
