public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Migration {
    public struct Deprecations: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Migration {
    public var deprecations: Elastic.Elasticsearch.Path.Migration.Deprecations { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Migration.Deprecations {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.Deprecations.Reply.Get { try await self.contract.migration.deprecations.get() }
}
