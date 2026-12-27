public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportIlmIndicatorDetails: Hashable, Sendable, JSON.Coded {
        public var ilmStatus: Elastic.Elasticsearch.HealthReportIlmIndicatorDetails.IlmStatus
        public var policies: Int64
        public var stagnatingIndices: Int64

        public init(ilmStatus: Elastic.Elasticsearch.HealthReportIlmIndicatorDetails.IlmStatus, policies: Int64, stagnatingIndices: Int64) {
            self.ilmStatus = ilmStatus
            self.policies = policies
            self.stagnatingIndices = stagnatingIndices
        }
    }
}

extension Elastic.Elasticsearch.HealthReportIlmIndicatorDetails.IlmStatus {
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

extension Elastic.Elasticsearch.HealthReportIlmIndicatorDetails {
    public enum IlmStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case stopping
        case stopped
        case other(String)
    }
}
