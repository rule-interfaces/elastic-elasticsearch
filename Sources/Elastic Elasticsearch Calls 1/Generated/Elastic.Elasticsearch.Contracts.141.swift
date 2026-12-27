public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Migration {
    public struct SystemFeatures: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Migration {
    public var systemFeatures: Elastic.Elasticsearch.Path.Migration.SystemFeatures { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Migration.SystemFeatures {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply.Get { try await self.contract.migration.systemFeatures.get() }

    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.SystemFeatures.Reply.CallAsFunction {
        try await self.contract.migration.systemFeatures()
    }
}
