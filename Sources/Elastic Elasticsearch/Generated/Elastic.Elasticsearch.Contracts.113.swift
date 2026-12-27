public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security {
    public struct Uid: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let uid: String
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public func uid(_ uid: String) -> Elastic.Elasticsearch.Path.Security.Uid { .init(contract: contract, uid: uid) }
}

extension Elastic.Elasticsearch.Path.Security.Uid {
    public func get(
        data: ElasticElasticsearchContracts7.Security.Profile.Request.GetQuery.Data? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.Reply.Get {
        try await self.contract.security.profile.get(uid: self.uid, ElasticElasticsearchContracts7.Security.Profile.Request.GetQuery(data: data))
    }
}
