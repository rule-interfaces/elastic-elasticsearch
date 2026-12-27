public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security {
    public struct Realms: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let realms: String
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public func realms(_ realms: String) -> Elastic.Elasticsearch.Path.Security.Realms { .init(contract: contract, realms: realms) }
}

extension Elastic.Elasticsearch.Path.Security.Realms {
    public func clearCache(usernames: [String]? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Realm.Reply.ClearCache {
        try await self.contract.security.realm.clearCache(realms: self.realms, ElasticElasticsearchContracts7.Security.Realm.Request.ClearCacheQuery(usernames: usernames))
    }
}
