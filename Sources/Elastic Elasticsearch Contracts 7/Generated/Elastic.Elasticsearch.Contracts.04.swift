public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Profile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HasPrivileges: HasPrivileges.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Reply.Get
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.HasPrivileges: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/profile/_has_privileges"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/profile/_has_privileges"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.HasPrivileges {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var uids: [String]
        public var privileges: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfilePrivilegesCheck

        public init(uids: [String], privileges: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfilePrivilegesCheck) {
            self.uids = uids
            self.privileges = privileges
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var uids: [String]
        public var privileges: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfilePrivilegesCheck

        public init(uids: [String], privileges: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfilePrivilegesCheck) {
            self.uids = uids
            self.privileges = privileges
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.HasPrivileges {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var hasPrivilegeUids: [String]
        public var errors: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfileHasPrivilegesUserProfileErrors?

        public init(hasPrivilegeUids: [String], errors: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfileHasPrivilegesUserProfileErrors? = nil) {
            self.hasPrivilegeUids = hasPrivilegeUids
            self.errors = errors
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var hasPrivilegeUids: [String]
        public var errors: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfileHasPrivilegesUserProfileErrors?

        public init(hasPrivilegeUids: [String], errors: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfileHasPrivilegesUserProfileErrors? = nil) {
            self.hasPrivilegeUids = hasPrivilegeUids
            self.errors = errors
        }
    }
}
