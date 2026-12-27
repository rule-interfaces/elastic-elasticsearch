public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportDataStreamLifecycleIndicator: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.HealthReportDataStreamLifecycleIndicator.Status
        public var symptom: String
        public var impacts: [Elastic.Elasticsearch.HealthReportImpact]?
        public var diagnosis: [Elastic.Elasticsearch.HealthReportDiagnosis]?
        public var details: Elastic.Elasticsearch.HealthReportDataStreamLifecycleDetails?

        public init(
            status: Elastic.Elasticsearch.HealthReportDataStreamLifecycleIndicator.Status,
            symptom: String,
            impacts: [Elastic.Elasticsearch.HealthReportImpact]? = nil,
            diagnosis: [Elastic.Elasticsearch.HealthReportDiagnosis]? = nil,
            details: Elastic.Elasticsearch.HealthReportDataStreamLifecycleDetails? = nil
        ) {
            self.status = status
            self.symptom = symptom
            self.impacts = impacts
            self.diagnosis = diagnosis
            self.details = details
        }
    }
}

extension Elastic.Elasticsearch.HealthReportDataStreamLifecycleIndicator.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "green": .green
            case "yellow": .yellow
            case "red": .red
            case "unknown": .unknown
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .green: "green"
        case .yellow: "yellow"
        case .red: "red"
        case .unknown: "unknown"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.HealthReportDataStreamLifecycleIndicator {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case green
        case yellow
        case red
        case unknown
        case unavailable
        case other(String)
    }
}
