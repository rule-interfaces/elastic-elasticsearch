public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Shards: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var shards: Elastic.Elasticsearch.Path.Cat.Shards { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Shards {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatShardColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Shards.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Shards.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatShardsShardsRecord] {
        try await self.contract.cat.shards.list(
            ElasticElasticsearchContracts1.Cat.Shards.Request.ListQuery(h: h, s: s, masterTimeout: masterTimeout, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
