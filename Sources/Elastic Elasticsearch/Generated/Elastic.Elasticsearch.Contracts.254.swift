public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct PauseFollow: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var pauseFollow: Elastic.Elasticsearch.Path.Item.Ccr.PauseFollow { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.PauseFollow {
    public func callAsFunction(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.pauseFollow(index: self.index, ElasticElasticsearchContracts1.Ccr.PauseFollow.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout))
    }
}
