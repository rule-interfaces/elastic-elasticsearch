public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Pit: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var pit: Elastic.Elasticsearch.Path.Pit { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Pit {
    public func delete(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Pit.Reply.Delete {
        try await self.contract.pit.delete(ElasticElasticsearchContracts1.Pit.Request.Delete(id: id))
    }
}
