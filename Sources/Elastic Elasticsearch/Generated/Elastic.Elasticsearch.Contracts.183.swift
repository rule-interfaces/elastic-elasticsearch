public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Xpack: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var xpack: Elastic.Elasticsearch.Path.Xpack { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Xpack {
    public func get(
        categories: [ElasticElasticsearchContracts8.Xpack.Request.GetQuery.Categories]? = nil,
        acceptEnterprise: Bool? = nil,
        human: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Xpack.Reply.Get {
        try await self.contract.xpack.get(ElasticElasticsearchContracts8.Xpack.Request.GetQuery(categories: categories, acceptEnterprise: acceptEnterprise, human: human))
    }
}
