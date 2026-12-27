public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security {
    public struct Ids: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let ids: String
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public func ids(_ ids: String) -> Elastic.Elasticsearch.Path.Security.Ids { .init(contract: contract, ids: ids) }
}

extension Elastic.Elasticsearch.Path.Security.Ids {
    public func clearCache() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.ClearCache {
        try await self.contract.security.apiKey.clearCache(ids: self.ids)
    }
}
