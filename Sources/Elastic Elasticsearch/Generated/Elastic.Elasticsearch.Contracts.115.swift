public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Security.Uid {
    public struct Enable: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let uid: String
    }
}

extension Elastic.Elasticsearch.Path.Security.Uid {
    public var enable: Elastic.Elasticsearch.Path.Security.Uid.Enable { .init(contract: contract, uid: uid) }
}

extension Elastic.Elasticsearch.Path.Security.Uid.Enable {
    public func callAsFunction(
        refresh: ElasticElasticsearchContracts7.Security.Profile.Enable.RequestValues.CallAsFunctionQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.security.profile.enable(uid: self.uid, ElasticElasticsearchContracts7.Security.Profile.Enable.RequestValues.CallAsFunctionQuery(refresh: refresh))
    }

    public func put(
        refresh: ElasticElasticsearchContracts7.Security.Profile.Enable.RequestValues.PutQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.security.profile.enable.put(uid: self.uid, ElasticElasticsearchContracts7.Security.Profile.Enable.RequestValues.PutQuery(refresh: refresh))
    }
}
