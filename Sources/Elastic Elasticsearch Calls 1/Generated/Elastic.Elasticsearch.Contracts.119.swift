public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Query.Queries {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Query.Queries {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Query.Queries.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Query.Queries.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.Queries.Reply.GetId { try await self.contract.query.queries.get(id: self.id) }
}
