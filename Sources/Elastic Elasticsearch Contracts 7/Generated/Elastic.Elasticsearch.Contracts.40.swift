public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oidc: Oidc.Interface, Sendable {
        public protocol Interface {
            var authenticate: ElasticElasticsearchContracts7.Security.Oidc.Authenticate { get }
            var logout: ElasticElasticsearchContracts7.Security.Oidc.Logout { get }
            var prepare: ElasticElasticsearchContracts7.Security.Oidc.Prepare { get }
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oidc: HTTP.Interface {}
