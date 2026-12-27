public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Lifecycle {
    public struct Explain: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Lifecycle {
    public var explain: Elastic.Elasticsearch.Path.Item.Lifecycle.Explain { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Lifecycle.Explain {
    public func get(includeDefaults: Bool? = nil, masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Lifecycle.Explain.Reply.Get {
        try await self.contract.lifecycle.explain.get(
            index: self.index,
            ElasticElasticsearchContracts3.Lifecycle.Explain.Request.GetQuery(includeDefaults: includeDefaults, masterTimeout: masterTimeout)
        )
    }
}
