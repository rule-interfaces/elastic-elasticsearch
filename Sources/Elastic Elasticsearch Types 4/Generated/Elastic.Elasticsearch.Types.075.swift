public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalytics: Hashable, Sendable, JSON.Coded {
        public var dataCounts: Elastic.Elasticsearch.MlDataframeAnalyticsStatsDataCounts
        public var id: String
        public var memoryUsage: Elastic.Elasticsearch.MlDataframeAnalyticsStatsMemoryUsage
        public var progress: [Elastic.Elasticsearch.MlDataframeAnalyticsStatsProgress]
        public var state: Elastic.Elasticsearch.MlDataframeAnalytics.State
        public var analysisStats: Elastic.Elasticsearch.MlDataframeAnalyticsStatsContainer?
        public var assignmentExplanation: String?
        public var node: Elastic.Elasticsearch.NodeAttributes?

        @inline(never)
        public init(
            dataCounts: Elastic.Elasticsearch.MlDataframeAnalyticsStatsDataCounts,
            id: String,
            memoryUsage: Elastic.Elasticsearch.MlDataframeAnalyticsStatsMemoryUsage,
            progress: [Elastic.Elasticsearch.MlDataframeAnalyticsStatsProgress],
            state: Elastic.Elasticsearch.MlDataframeAnalytics.State,
            analysisStats: Elastic.Elasticsearch.MlDataframeAnalyticsStatsContainer? = nil,
            assignmentExplanation: String? = nil,
            node: Elastic.Elasticsearch.NodeAttributes? = nil
        ) {
            self.dataCounts = dataCounts
            self.id = id
            self.memoryUsage = memoryUsage
            self.progress = progress
            self.state = state
            self.analysisStats = analysisStats
            self.assignmentExplanation = assignmentExplanation
            self.node = node
        }
    }
}

extension Elastic.Elasticsearch.MlDataframeAnalytics.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "stopped": .stopped
            case "starting": .starting
            case "stopping": .stopping
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .stopped: "stopped"
        case .starting: "starting"
        case .stopping: "stopping"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlDataframeAnalytics {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case stopped
        case starting
        case stopping
        case failed
        case other(String)
    }
}
