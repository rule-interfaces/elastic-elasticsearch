public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct Follow: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var follow: Elastic.Elasticsearch.Path.Item.Ccr.Follow { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.Follow {
    public func replace(
        _ query: ElasticElasticsearchContracts1.Ccr.Follow.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts1.Ccr.Follow.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.Follow.Reply.Replace {
        try await self.contract.ccr.follow.replace(index: self.index, query, request)
    }
}
