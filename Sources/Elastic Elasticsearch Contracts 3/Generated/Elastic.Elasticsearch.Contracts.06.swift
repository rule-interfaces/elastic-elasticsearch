public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3.Migration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SystemFeatures: SystemFeatures.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply.Get
            func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts3.Migration.SystemFeatures: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Migration.SystemFeatures.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_migration/system_features"
    }
}

extension ElasticElasticsearchContracts3.Migration.SystemFeatures.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_migration/system_features"
    }
}

extension ElasticElasticsearchContracts3.Migration.SystemFeatures {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var features: [Elastic.Elasticsearch.MigrationGetFeatureUpgradeStatusMigrationFeature]
        public var migrationStatus: ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply.Get.MigrationStatus

        public init(
            features: [Elastic.Elasticsearch.MigrationGetFeatureUpgradeStatusMigrationFeature],
            migrationStatus: ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply.Get.MigrationStatus
        ) {
            self.features = features
            self.migrationStatus = migrationStatus
        }
    }
}

extension ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool
        public var features: [Elastic.Elasticsearch.MigrationPostFeatureUpgradeMigrationFeature]?
        public var reason: String?

        public init(accepted: Bool, features: [Elastic.Elasticsearch.MigrationPostFeatureUpgradeMigrationFeature]? = nil, reason: String? = nil) {
            self.accepted = accepted
            self.features = features
            self.reason = reason
        }
    }
}

extension ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply.Get.MigrationStatus {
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

extension ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply.Get {
    public enum MigrationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noMigrationNeeded
        case migrationNeeded
        case inProgress
        case error
        case other(String)
    }
}
