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
    public struct Ack: Ack.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(watchId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply.CallAsFunctionWatchId
            func put(watchId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply.PutWatchId
            func callAsFunction(watchId: String, actionId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply.CallAsFunctionWatchIdActionId
            func put(watchId: String, actionId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply.PutWatchIdActionId
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack.WatchId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_watcher/watch"
        \.watchId
        "_ack"
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack.PutWatchId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_watcher/watch"
        \.watchId
        "_ack"
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack.WatchIdActionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_watcher/watch"
        \.watchId
        "_ack"
        \.actionId
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack.PutWatchIdActionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_watcher/watch"
        \.watchId
        "_ack"
        \.actionId
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionWatchId: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.WatcherWatchStatus

        public init(status: Elastic.Elasticsearch.WatcherWatchStatus) {
            self.status = status
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutWatchId: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.WatcherWatchStatus

        public init(status: Elastic.Elasticsearch.WatcherWatchStatus) {
            self.status = status
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionWatchIdActionId: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.WatcherWatchStatus

        public init(status: Elastic.Elasticsearch.WatcherWatchStatus) {
            self.status = status
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Ack.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutWatchIdActionId: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.WatcherWatchStatus

        public init(status: Elastic.Elasticsearch.WatcherWatchStatus) {
            self.status = status
        }
    }
}
