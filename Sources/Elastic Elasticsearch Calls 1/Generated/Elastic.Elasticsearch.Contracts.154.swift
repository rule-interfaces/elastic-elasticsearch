public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public var stats: Elastic.Elasticsearch.Path.DataStream.Item.Stats { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Item.Stats {
    public func get(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Stats.Reply.GetName {
        try await self.contract.dataStream.stats.get(name: self.name, ElasticElasticsearchContracts3.DataStream.Stats.Request.GetNameQuery(expandWildcards: expandWildcards))
    }
}
