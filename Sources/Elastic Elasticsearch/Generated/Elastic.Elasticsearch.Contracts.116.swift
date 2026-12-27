public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Security.Uid {
    public struct Data: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let uid: String
    }
}

extension Elastic.Elasticsearch.Path.Security.Uid {
    public var data: Elastic.Elasticsearch.Path.Security.Uid.Data { .init(contract: contract, uid: uid) }
}

extension Elastic.Elasticsearch.Path.Security.Uid.Data {
    public func create(
        _ query: ElasticElasticsearchContracts7.Security.Profile.Data.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts7.Security.Profile.Data.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.security.profile.data.create(uid: self.uid, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts7.Security.Profile.Data.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts7.Security.Profile.Data.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.security.profile.data.replace(uid: self.uid, query, request)
    }
}
