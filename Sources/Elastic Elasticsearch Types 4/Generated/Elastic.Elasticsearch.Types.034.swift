public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigrationGetFeatureUpgradeStatusMigrationFeature: Hashable, Sendable, JSON.Coded {
        public var featureName: String
        public var minimumIndexVersion: String
        public var migrationStatus: Elastic.Elasticsearch.MigrationGetFeatureUpgradeStatusMigrationFeature.MigrationStatus
        public var indices: [Elastic.Elasticsearch.MigrationGetFeatureUpgradeStatusMigrationFeatureIndexInfo]

        public init(
            featureName: String,
            minimumIndexVersion: String,
            migrationStatus: Elastic.Elasticsearch.MigrationGetFeatureUpgradeStatusMigrationFeature.MigrationStatus,
            indices: [Elastic.Elasticsearch.MigrationGetFeatureUpgradeStatusMigrationFeatureIndexInfo]
        ) {
            self.featureName = featureName
            self.minimumIndexVersion = minimumIndexVersion
            self.migrationStatus = migrationStatus
            self.indices = indices
        }
    }
}

extension Elastic.Elasticsearch.MigrationGetFeatureUpgradeStatusMigrationFeature.MigrationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_MIGRATION_NEEDED": .noMigrationNeeded
            case "MIGRATION_NEEDED": .migrationNeeded
            case "IN_PROGRESS": .inProgress
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noMigrationNeeded: "NO_MIGRATION_NEEDED"
        case .migrationNeeded: "MIGRATION_NEEDED"
        case .inProgress: "IN_PROGRESS"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MigrationGetFeatureUpgradeStatusMigrationFeature {
    public enum MigrationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noMigrationNeeded
        case migrationNeeded
        case inProgress
        case error
        case other(String)
    }
}
