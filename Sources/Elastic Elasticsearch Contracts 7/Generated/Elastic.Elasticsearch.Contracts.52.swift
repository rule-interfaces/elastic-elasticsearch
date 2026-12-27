public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Security: Security.Interface, Sendable {
        public protocol Interface {
            var profile: ElasticElasticsearchContracts7.Security.Profile { get }
            var authenticate: ElasticElasticsearchContracts7.Security.Authenticate { get }
            var role: ElasticElasticsearchContracts7.Security.Role { get }
            var apiKey: ElasticElasticsearchContracts7.Security.ApiKey { get }
            var user: ElasticElasticsearchContracts7.Security.User { get }
            var privilege: ElasticElasticsearchContracts7.Security.Privilege { get }
            var realm: ElasticElasticsearchContracts7.Security.Realm { get }
            var service: ElasticElasticsearchContracts7.Security.Service { get }
            var crossCluster: ElasticElasticsearchContracts7.Security.CrossCluster { get }
            var delegatePki: ElasticElasticsearchContracts7.Security.DelegatePki { get }
            var roleMapping: ElasticElasticsearchContracts7.Security.RoleMapping { get }
            var enroll: ElasticElasticsearchContracts7.Security.Enroll { get }
            var settings: ElasticElasticsearchContracts7.Security.Settings { get }
            var stats: ElasticElasticsearchContracts7.Security.Stats { get }
            var oauth2: ElasticElasticsearchContracts7.Security.Oauth2 { get }
            var oidc: ElasticElasticsearchContracts7.Security.Oidc { get }
            var query: ElasticElasticsearchContracts7.Security.Query { get }
            var saml: ElasticElasticsearchContracts7.Security.Saml { get }
        }
    }
}

extension ElasticElasticsearchContracts7.Security: HTTP.Interface {}
