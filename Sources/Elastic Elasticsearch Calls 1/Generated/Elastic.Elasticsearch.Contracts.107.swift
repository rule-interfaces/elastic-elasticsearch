public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Eql.Search.Status {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Eql.Search.Status {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Eql.Search.Status.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Eql.Search.Status.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Eql.Search.Status.Reply.Get { try await self.contract.eql.search.status.get(id: self.id) }
}
