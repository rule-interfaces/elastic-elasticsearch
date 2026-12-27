public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Sql.Async {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Sql.Async {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Sql.Async.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Sql.Async.Item {
    public func get(
        delimiter: String? = nil,
        format: String? = nil,
        keepAlive: String? = nil,
        waitForCompletionTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Async.Reply.Get {
        try await self.contract.sql.async.get(
            id: self.id,
            ElasticElasticsearchContracts7.Sql.Async.Request.GetQuery(delimiter: delimiter, format: format, keepAlive: keepAlive, waitForCompletionTimeout: waitForCompletionTimeout)
        )
    }
}
