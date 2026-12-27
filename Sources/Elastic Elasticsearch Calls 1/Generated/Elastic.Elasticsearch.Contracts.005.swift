import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.AsyncSearch.Status {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.AsyncSearch.Status {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.AsyncSearch.Status.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.AsyncSearch.Status.Item {
    public func get(keepAlive: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AsyncSearchStatusStatusResponseBase {
        try await self.contract.asyncSearch.status.get(id: self.id, ElasticElasticsearchContracts1.AsyncSearch.Status.Request.GetQuery(keepAlive: keepAlive))
    }
}
