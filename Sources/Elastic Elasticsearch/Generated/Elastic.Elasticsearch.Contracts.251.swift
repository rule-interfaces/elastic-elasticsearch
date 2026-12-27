public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct Info: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var info: Elastic.Elasticsearch.Path.Item.Ccr.Info { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.Info {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.Info.Reply.Get {
        try await self.contract.ccr.info.get(index: self.index, ElasticElasticsearchContracts1.Ccr.Info.Request.GetQuery(masterTimeout: masterTimeout))
    }
}
