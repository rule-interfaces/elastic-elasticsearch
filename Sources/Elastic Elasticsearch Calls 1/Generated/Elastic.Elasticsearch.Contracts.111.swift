public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Query.Async {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Query.Async {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Query.Async.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Query.Async.Item {
    public func get(
        dropNullColumns: Bool? = nil,
        format: ElasticElasticsearchContracts2.Query.Async.RequestValues.GetQuery.Format? = nil,
        keepAlive: String? = nil,
        waitForCompletionTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlAsyncEsqlResult {
        try await self.contract.query.async.get(
            id: self.id,
            ElasticElasticsearchContracts2.Query.Async.RequestValues.GetQuery(
                dropNullColumns: dropNullColumns,
                format: format,
                keepAlive: keepAlive,
                waitForCompletionTimeout: waitForCompletionTimeout
            )
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.query.async.delete(id: self.id) }

    public func stop(dropNullColumns: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlAsyncEsqlResult {
        try await self.contract.query.async.stop(id: self.id, ElasticElasticsearchContracts2.Query.Async.RequestValues.StopQuery(dropNullColumns: dropNullColumns))
    }
}
