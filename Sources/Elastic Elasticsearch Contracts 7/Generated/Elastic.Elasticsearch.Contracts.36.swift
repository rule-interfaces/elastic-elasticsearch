public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var token: ElasticElasticsearchContracts7.Security.Oauth2.Token { get }
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oauth2: HTTP.Interface {}
