public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlJobStats: Hashable, Sendable, JSON.Coded {
        public var dataCounts: Elastic.Elasticsearch.MlDataCounts
        public var forecastsStats: Elastic.Elasticsearch.MlJobForecastStatistics
        public var jobId: String
        public var modelSizeStats: Elastic.Elasticsearch.MlModelSizeStats
        public var state: Elastic.Elasticsearch.MlJobStats.State
        public var timingStats: Elastic.Elasticsearch.MlJobTimingStats
        public var assignmentExplanation: String?
        public var node: Elastic.Elasticsearch.MlDiscoveryNodeCompact?
        public var openTime: Elastic.Elasticsearch.DateTime?
        public var deleting: Bool?

        @inline(never)
        public init(
            dataCounts: Elastic.Elasticsearch.MlDataCounts,
            forecastsStats: Elastic.Elasticsearch.MlJobForecastStatistics,
            jobId: String,
            modelSizeStats: Elastic.Elasticsearch.MlModelSizeStats,
            state: Elastic.Elasticsearch.MlJobStats.State,
            timingStats: Elastic.Elasticsearch.MlJobTimingStats,
            assignmentExplanation: String? = nil,
            node: Elastic.Elasticsearch.MlDiscoveryNodeCompact? = nil,
            openTime: Elastic.Elasticsearch.DateTime? = nil,
            deleting: Bool? = nil
        ) {
            self.dataCounts = dataCounts
            self.forecastsStats = forecastsStats
            self.jobId = jobId
            self.modelSizeStats = modelSizeStats
            self.state = state
            self.timingStats = timingStats
            self.assignmentExplanation = assignmentExplanation
            self.node = node
            self.openTime = openTime
            self.deleting = deleting
        }
    }
}

extension Elastic.Elasticsearch.MlJobStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closing": .closing
            case "closed": .closed
            case "opened": .opened
            case "failed": .failed
            case "opening": .opening
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closing: "closing"
        case .closed: "closed"
        case .opened: "opened"
        case .failed: "failed"
        case .opening: "opening"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlJobStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closing
        case closed
        case opened
        case failed
        case opening
        case other(String)
    }
}
