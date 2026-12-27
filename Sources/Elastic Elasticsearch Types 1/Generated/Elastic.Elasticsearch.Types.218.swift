public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportImpact: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var impactAreas: [Elastic.Elasticsearch.HealthReportImpact.ImpactAreas]
        public var severity: Int64

        public init(description: String, id: String, impactAreas: [Elastic.Elasticsearch.HealthReportImpact.ImpactAreas], severity: Int64) {
            self.description = description
            self.id = id
            self.impactAreas = impactAreas
            self.severity = severity
        }
    }
}

extension Elastic.Elasticsearch.HealthReportImpact.ImpactAreas {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "search": .search
            case "ingest": .ingest
            case "backup": .backup
            case "deployment_management": .deploymentManagement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .search: "search"
        case .ingest: "ingest"
        case .backup: "backup"
        case .deploymentManagement: "deployment_management"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.HealthReportImpact {
    public enum ImpactAreas: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case ingest
        case backup
        case deploymentManagement
        case other(String)
    }
}
