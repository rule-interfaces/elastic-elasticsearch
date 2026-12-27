public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Migration {
    public struct Deprecations: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Migration {
    public var deprecations: Elastic.Elasticsearch.Path.Item.Migration.Deprecations { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Migration.Deprecations {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.Deprecations.Reply.GetIndex {
        try await self.contract.migration.deprecations.get(index: self.index)
    }
}
