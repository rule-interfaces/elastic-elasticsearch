public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item.Update {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Update {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Item.Update.Item { .init(contract: contract, index: index, id: id) }
}

extension Elastic.Elasticsearch.Path.Item.Update.Item {
    public func update(
        _ query: ElasticElasticsearchContracts8.Update.Request.UpdateQuery,
        _ request: ElasticElasticsearchContracts8.Update.Request.Update
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.UpdateUpdateWriteResponseBase {
        try await self.contract.update.update(index: self.index, id: self.id, query, request)
    }
}
