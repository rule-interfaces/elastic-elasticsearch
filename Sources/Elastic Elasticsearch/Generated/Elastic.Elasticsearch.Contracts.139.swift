public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Sql.Async.Delete {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Sql.Async.Delete {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Sql.Async.Delete.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Sql.Async.Delete.Item {
    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.sql.async.delete.delete(id: self.id) }
}
