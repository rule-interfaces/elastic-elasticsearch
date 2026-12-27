import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Eql.Search {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Eql.Search {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Eql.Search.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Eql.Search.Item {
    public func get(keepAlive: String? = nil, waitForCompletionTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EqlEqlSearchResponseBase {
        try await self.contract.eql.search.get(
            id: self.id,
            ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIdQuery(keepAlive: keepAlive, waitForCompletionTimeout: waitForCompletionTimeout)
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.eql.search.delete(id: self.id) }
}
