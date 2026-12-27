import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Migration {
    public struct Reindex: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Migration {
    public var reindex: Elastic.Elasticsearch.Path.Migration.Reindex { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Migration.Reindex {
    public func callAsFunction(source: Elastic.Elasticsearch.IndicesMigrateReindexSourceIndex) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.migration.reindex(ElasticElasticsearchContracts3.Migration.Reindex.RequestValues.CallAsFunction(source: source))
    }
}
