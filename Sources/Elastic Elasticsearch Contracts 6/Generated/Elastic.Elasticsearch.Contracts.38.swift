public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Application: Application.Interface, Sendable {
        public protocol Interface {
            var searchApplication: ElasticElasticsearchContracts6.Application.SearchApplication { get }
            var analytics: ElasticElasticsearchContracts6.Application.Analytics { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Application: HTTP.Interface {}
