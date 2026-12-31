import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.AsyncSearch {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.AsyncSearch {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.AsyncSearch.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.AsyncSearch.Item {
    public func get(
        keepAlive: String? = nil,
        typedKeys: Bool? = nil,
        waitForCompletionTimeout: String? = nil,
        returnIntermediateResults: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AsyncSearchAsyncSearchDocumentResponseBase {
        try await self.contract.asyncSearch.get(
            id: self.id,
            ElasticElasticsearchContracts1.AsyncSearch.RequestValues.GetQuery(
                keepAlive: keepAlive,
                typedKeys: typedKeys,
                waitForCompletionTimeout: waitForCompletionTimeout,
                returnIntermediateResults: returnIntermediateResults
            )
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.asyncSearch.delete(id: self.id) }
}
