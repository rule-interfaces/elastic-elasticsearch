public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Ilm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MigrateToDataTiers: MigrateToDataTiers.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ilm/migrate_to_data_tiers"
        HTTP.Query.form(ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var masterTimeout: String?

        public init(dryRun: Bool? = nil, masterTimeout: String? = nil) {
            self.dryRun = dryRun
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var legacyTemplateToDelete: String?
        public var nodeAttribute: String?

        public init(legacyTemplateToDelete: String? = nil, nodeAttribute: String? = nil) {
            self.legacyTemplateToDelete = legacyTemplateToDelete
            self.nodeAttribute = nodeAttribute
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var dryRun: Bool
        public var removedLegacyTemplate: String
        public var migratedIlmPolicies: [String]
        public var migratedIndices: Elastic.Elasticsearch.Indices
        public var migratedLegacyTemplates: [String]
        public var migratedComposableTemplates: [String]
        public var migratedComponentTemplates: [String]

        public init(
            dryRun: Bool,
            removedLegacyTemplate: String,
            migratedIlmPolicies: [String],
            migratedIndices: Elastic.Elasticsearch.Indices,
            migratedLegacyTemplates: [String],
            migratedComposableTemplates: [String],
            migratedComponentTemplates: [String]
        ) {
            self.dryRun = dryRun
            self.removedLegacyTemplate = removedLegacyTemplate
            self.migratedIlmPolicies = migratedIlmPolicies
            self.migratedIndices = migratedIndices
            self.migratedLegacyTemplates = migratedLegacyTemplates
            self.migratedComposableTemplates = migratedComposableTemplates
            self.migratedComponentTemplates = migratedComponentTemplates
        }
    }
}
