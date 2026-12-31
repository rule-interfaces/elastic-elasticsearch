public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportSlmIndicatorDetails: Hashable, Sendable, JSON.Coded {
        public var slmStatus: Elastic.Elasticsearch.HealthReportSlmIndicatorDetails.SlmStatus
        public var policies: Int64
        public var unhealthyPolicies: Elastic.Elasticsearch.HealthReportSlmIndicatorUnhealthyPolicies?

        public init(
            slmStatus: Elastic.Elasticsearch.HealthReportSlmIndicatorDetails.SlmStatus,
            policies: Int64,
            unhealthyPolicies: Elastic.Elasticsearch.HealthReportSlmIndicatorUnhealthyPolicies? = nil
        ) {
            self.slmStatus = slmStatus
            self.policies = policies
            self.unhealthyPolicies = unhealthyPolicies
        }
    }
}

extension Elastic.Elasticsearch.HealthReportSlmIndicatorDetails.SlmStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUNNING": .running
            case "STOPPING": .stopping
            case "STOPPED": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "RUNNING"
        case .stopping: "STOPPING"
        case .stopped: "STOPPED"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.HealthReportSlmIndicatorDetails {
    public enum SlmStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case stopping
        case stopped
        case other(String)
    }
}
