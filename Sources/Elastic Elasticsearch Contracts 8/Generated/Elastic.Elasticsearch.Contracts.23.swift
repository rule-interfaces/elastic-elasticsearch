public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts8.Watcher {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var watches: ElasticElasticsearchContracts8.Watcher.Query.Watches { get }
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Query: HTTP.Interface {}
