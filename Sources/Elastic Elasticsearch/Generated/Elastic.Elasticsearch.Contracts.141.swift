public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Sql.Async.Status {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Sql.Async.Status {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Sql.Async.Status.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Sql.Async.Status.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Async.Status.Reply.Get { try await self.contract.sql.async.status.get(id: self.id) }
}
