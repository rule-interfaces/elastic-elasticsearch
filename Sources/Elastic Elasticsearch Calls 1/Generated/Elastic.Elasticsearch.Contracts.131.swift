public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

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
        _ query: ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Ilm.MigrateToDataTiers.Reply.CallAsFunction {
        try await self.contract.ilm.migrateToDataTiers(query, request)
    }
}
