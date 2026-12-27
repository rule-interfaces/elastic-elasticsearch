public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts8.Watcher.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(watchId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Reply.CallAsFunction
            func put(watchId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Reply.Put
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Deactivate: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_watcher/watch"
        \.watchId
        "_deactivate"
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Put: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_watcher/watch"
        \.watchId
        "_deactivate"
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Deactivate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.WatcherActivationStatus

        public init(status: Elastic.Elasticsearch.WatcherActivationStatus) {
            self.status = status
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Deactivate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Put: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.WatcherActivationStatus

        public init(status: Elastic.Elasticsearch.WatcherActivationStatus) {
            self.status = status
        }
    }
}
