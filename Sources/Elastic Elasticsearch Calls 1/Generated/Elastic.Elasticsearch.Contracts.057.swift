public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ccr {
    public struct AutoFollow: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ccr {
    public var autoFollow: Elastic.Elasticsearch.Path.Ccr.AutoFollow { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ccr.AutoFollow {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.AutoFollow.Reply.GetQuery {
        try await self.contract.ccr.autoFollow.get(ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.GetQuery(masterTimeout: masterTimeout))
    }
}
