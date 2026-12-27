public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherStatsWatcherNodeStats: Hashable, Sendable, JSON.Coded {
        public var executionThreadPool: Elastic.Elasticsearch.WatcherExecutionThreadPool
        public var watchCount: Int64
        public var watcherState: Elastic.Elasticsearch.WatcherStatsWatcherNodeStats.WatcherState
        public var nodeId: String
        public var currentWatches: [Elastic.Elasticsearch.WatcherStatsWatchRecordStats]?
        public var queuedWatches: [Elastic.Elasticsearch.WatcherStatsWatchRecordQueuedStats]?

        public init(
            executionThreadPool: Elastic.Elasticsearch.WatcherExecutionThreadPool,
            watchCount: Int64,
            watcherState: Elastic.Elasticsearch.WatcherStatsWatcherNodeStats.WatcherState,
            nodeId: String,
            currentWatches: [Elastic.Elasticsearch.WatcherStatsWatchRecordStats]? = nil,
            queuedWatches: [Elastic.Elasticsearch.WatcherStatsWatchRecordQueuedStats]? = nil
        ) {
            self.executionThreadPool = executionThreadPool
            self.watchCount = watchCount
            self.watcherState = watcherState
            self.nodeId = nodeId
            self.currentWatches = currentWatches
            self.queuedWatches = queuedWatches
        }
    }
}

extension Elastic.Elasticsearch.WatcherStatsWatcherNodeStats.WatcherState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stopped": .stopped
            case "starting": .starting
            case "started": .started
            case "stopping": .stopping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stopped: "stopped"
        case .starting: "starting"
        case .started: "started"
        case .stopping: "stopping"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherStatsWatcherNodeStats {
    public enum WatcherState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopped
        case starting
        case started
        case stopping
        case other(String)
    }
}
