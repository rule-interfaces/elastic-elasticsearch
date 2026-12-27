public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watcher: Watcher.Interface, Sendable {
        public protocol Interface {
            var watch: ElasticElasticsearchContracts8.Watcher.Watch { get }
            var settings: ElasticElasticsearchContracts8.Watcher.Settings { get }
            var query: ElasticElasticsearchContracts8.Watcher.Query { get }
            var start: ElasticElasticsearchContracts8.Watcher.Start { get }
            var stats: ElasticElasticsearchContracts8.Watcher.Stats { get }
            var stop: ElasticElasticsearchContracts8.Watcher.Stop { get }
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher: HTTP.Interface {}
