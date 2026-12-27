public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Saml: Saml.Interface, Sendable {
        public protocol Interface {
            var authenticate: ElasticElasticsearchContracts7.Security.Saml.Authenticate { get }
            var completeLogout: ElasticElasticsearchContracts7.Security.Saml.CompleteLogout { get }
            var invalidate: ElasticElasticsearchContracts7.Security.Saml.Invalidate { get }
            var logout: ElasticElasticsearchContracts7.Security.Saml.Logout { get }
            var prepare: ElasticElasticsearchContracts7.Security.Saml.Prepare { get }
            var metadata: ElasticElasticsearchContracts7.Security.Saml.Metadata { get }
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Saml: HTTP.Interface {}
