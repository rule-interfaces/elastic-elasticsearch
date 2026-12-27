public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Security.Uid {
    public struct Disable: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let uid: String
    }
}

extension Elastic.Elasticsearch.Path.Security.Uid {
    public var disable: Elastic.Elasticsearch.Path.Security.Uid.Disable { .init(contract: contract, uid: uid) }
}

extension Elastic.Elasticsearch.Path.Security.Uid.Disable {
    public func callAsFunction(
        refresh: ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.CallAsFunctionQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.security.profile.disable(uid: self.uid, ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.CallAsFunctionQuery(refresh: refresh))
    }

    public func put(
        refresh: ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.PutQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.security.profile.disable.put(uid: self.uid, ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.PutQuery(refresh: refresh))
    }
}
