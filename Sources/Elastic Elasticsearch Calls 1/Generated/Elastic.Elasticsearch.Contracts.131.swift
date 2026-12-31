public import Elastic_Elasticsearch_Contracts_2

extension Elastic.Elasticsearch.Path.Ilm {
    public struct MigrateToDataTiers: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ilm {
    public var migrateToDataTiers: Elastic.Elasticsearch.Path.Ilm.MigrateToDataTiers { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ilm.MigrateToDataTiers {
    public func callAsFunction(
        dryRun: Bool? = nil,
        masterTimeout: String? = nil,
        legacyTemplateToDelete: String? = nil,
        nodeAttribute: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.Reply.CallAsFunction {
        try await self.contract.ilm.migrateToDataTiers(
            ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues.CallAsFunctionQuery(dryRun: dryRun, masterTimeout: masterTimeout),
            ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues.CallAsFunction(legacyTemplateToDelete: legacyTemplateToDelete, nodeAttribute: nodeAttribute)
        )
    }
}
