public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Shards {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Shards {
    public func callAsFunction(_ index: String) -> Elastic.Elasticsearch.Path.Cat.Shards.Item { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Cat.Shards.Item {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatShardColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Shards.Request.ListIndexQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Shards.Request.ListIndexQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatShardsShardsRecord] {
        try await self.contract.cat.shards.list(
            index: self.index,
            ElasticElasticsearchContracts1.Cat.Shards.Request.ListIndexQuery(h: h, s: s, masterTimeout: masterTimeout, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
