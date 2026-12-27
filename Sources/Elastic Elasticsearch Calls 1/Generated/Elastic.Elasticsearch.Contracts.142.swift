import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Migration {
    public struct Index: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Migration {
    public func index(_ index: String) -> Elastic.Elasticsearch.Path.Migration.Index { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Migration.Index {
    public func cancel() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.migration.reindex.cancel(index: self.index) }
}
