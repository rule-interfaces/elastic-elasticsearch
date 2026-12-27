public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct Unfollow: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var unfollow: Elastic.Elasticsearch.Path.Item.Ccr.Unfollow { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.Unfollow {
    public func callAsFunction(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.unfollow(index: self.index, ElasticElasticsearchContracts1.Ccr.Unfollow.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout))
    }
}
