public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Health: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var health: Elastic.Elasticsearch.Path.Cat.Health { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Health {
    public func list(
        ts: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatHealthColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Health.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Health.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatHealthHealthRecord] {
        try await self.contract.cat.health.list(ElasticElasticsearchContracts1.Cat.Health.Request.ListQuery(ts: ts, h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time))
    }
}
