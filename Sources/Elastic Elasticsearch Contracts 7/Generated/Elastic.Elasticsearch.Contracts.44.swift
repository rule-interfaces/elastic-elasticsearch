public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var apiKey: ElasticElasticsearchContracts7.Security.Query.ApiKey { get }
            var role: ElasticElasticsearchContracts7.Security.Query.Role { get }
            var user: ElasticElasticsearchContracts7.Security.Query.User { get }
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Query: HTTP.Interface {}
