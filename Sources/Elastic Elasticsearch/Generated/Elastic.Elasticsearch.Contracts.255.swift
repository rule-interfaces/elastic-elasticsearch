public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct ResumeFollow: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var resumeFollow: Elastic.Elasticsearch.Path.Item.Ccr.ResumeFollow { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.ResumeFollow {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.resumeFollow(index: self.index, query, request)
    }
}
