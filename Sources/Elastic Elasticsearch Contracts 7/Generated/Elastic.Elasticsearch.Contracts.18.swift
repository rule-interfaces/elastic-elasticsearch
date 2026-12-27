public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HasPrivileges: HasPrivileges.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.GetRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply.GetRequest
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.CallAsFunctionRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply.CallAsFunctionRequest
            func get(
                user: String,
                _ request: ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.GetUser
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply.GetUser
            func callAsFunction(
                user: String,
                _ request: ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.CallAsFunctionUser
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply.CallAsFunctionUser
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.GetRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/user/_has_privileges"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.GetRequest.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.Request: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/user/_has_privileges"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.CallAsFunctionRequest.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.GetUser: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/user"
        \.user
        "_has_privileges"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.GetUser.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.User: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/user"
        \.user
        "_has_privileges"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.CallAsFunctionUser.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRequest: Hashable, Sendable, JSON.Coded {
        public var application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]?
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]?
        public var index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]?

        public init(
            application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]? = nil,
            cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
            index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]? = nil
        ) {
            self.application = application
            self.cluster = cluster
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionRequest: Hashable, Sendable, JSON.Coded {
        public var application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]?
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]?
        public var index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]?

        public init(
            application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]? = nil,
            cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
            index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]? = nil
        ) {
            self.application = application
            self.cluster = cluster
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUser: Hashable, Sendable, JSON.Coded {
        public var application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]?
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]?
        public var index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]?

        public init(
            application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]? = nil,
            cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
            index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]? = nil
        ) {
            self.application = application
            self.cluster = cluster
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionUser: Hashable, Sendable, JSON.Coded {
        public var application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]?
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]?
        public var index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]?

        public init(
            application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]? = nil,
            cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
            index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]? = nil
        ) {
            self.application = application
            self.cluster = cluster
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRequest: Hashable, Sendable, JSON.Coded {
        public var application: [String: [String: [String: Bool]]]
        public var cluster: [String: Bool]
        public var hasAllRequested: Bool
        public var index: [String: [String: Bool]]
        public var username: String

        public init(application: [String: [String: [String: Bool]]], cluster: [String: Bool], hasAllRequested: Bool, index: [String: [String: Bool]], username: String) {
            self.application = application
            self.cluster = cluster
            self.hasAllRequested = hasAllRequested
            self.index = index
            self.username = username
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionRequest: Hashable, Sendable, JSON.Coded {
        public var application: [String: [String: [String: Bool]]]
        public var cluster: [String: Bool]
        public var hasAllRequested: Bool
        public var index: [String: [String: Bool]]
        public var username: String

        public init(application: [String: [String: [String: Bool]]], cluster: [String: Bool], hasAllRequested: Bool, index: [String: [String: Bool]], username: String) {
            self.application = application
            self.cluster = cluster
            self.hasAllRequested = hasAllRequested
            self.index = index
            self.username = username
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUser: Hashable, Sendable, JSON.Coded {
        public var application: [String: [String: [String: Bool]]]
        public var cluster: [String: Bool]
        public var hasAllRequested: Bool
        public var index: [String: [String: Bool]]
        public var username: String

        public init(application: [String: [String: [String: Bool]]], cluster: [String: Bool], hasAllRequested: Bool, index: [String: [String: Bool]], username: String) {
            self.application = application
            self.cluster = cluster
            self.hasAllRequested = hasAllRequested
            self.index = index
            self.username = username
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionUser: Hashable, Sendable, JSON.Coded {
        public var application: [String: [String: [String: Bool]]]
        public var cluster: [String: Bool]
        public var hasAllRequested: Bool
        public var index: [String: [String: Bool]]
        public var username: String

        public init(application: [String: [String: [String: Bool]]], cluster: [String: Bool], hasAllRequested: Bool, index: [String: [String: Bool]], username: String) {
            self.application = application
            self.cluster = cluster
            self.hasAllRequested = hasAllRequested
            self.index = index
            self.username = username
        }
    }
}
