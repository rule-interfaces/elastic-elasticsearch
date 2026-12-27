public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct ForgetFollower: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var forgetFollower: Elastic.Elasticsearch.Path.Item.Ccr.ForgetFollower { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.ForgetFollower {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.ForgetFollower.Reply.CallAsFunction {
        try await self.contract.ccr.forgetFollower(index: self.index, query, request)
    }
}
