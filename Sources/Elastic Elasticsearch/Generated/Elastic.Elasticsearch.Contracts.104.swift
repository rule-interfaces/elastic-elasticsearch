public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import JSON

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
        ifSeqNo: Int64? = nil,
        ifPrimaryTerm: Int64? = nil,
        refresh: ElasticElasticsearchContracts7.Security.Profile.Data.Request.CreateQuery.Refresh? = nil,
        labels: [String: JSON]? = nil,
        data: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.security.profile.data.create(
            uid: self.uid,
            ElasticElasticsearchContracts7.Security.Profile.Data.Request.CreateQuery(ifSeqNo: ifSeqNo, ifPrimaryTerm: ifPrimaryTerm, refresh: refresh),
            ElasticElasticsearchContracts7.Security.Profile.Data.Request.Create(labels: labels, data: data)
        )
    }

    public func replace(
        ifSeqNo: Int64? = nil,
        ifPrimaryTerm: Int64? = nil,
        refresh: ElasticElasticsearchContracts7.Security.Profile.Data.Request.ReplaceQuery.Refresh? = nil,
        labels: [String: JSON]? = nil,
        data: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.security.profile.data.replace(
            uid: self.uid,
            ElasticElasticsearchContracts7.Security.Profile.Data.Request.ReplaceQuery(ifSeqNo: ifSeqNo, ifPrimaryTerm: ifPrimaryTerm, refresh: refresh),
            ElasticElasticsearchContracts7.Security.Profile.Data.Request.Replace(labels: labels, data: data)
        )
    }
}
