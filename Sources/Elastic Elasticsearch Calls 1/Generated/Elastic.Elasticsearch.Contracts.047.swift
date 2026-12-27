public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Templates {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Templates {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Cat.Templates.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Cat.Templates.Item {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatTemplatesColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Templates.Request.ListNameQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Templates.Request.ListNameQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatTemplatesTemplatesRecord] {
        try await self.contract.cat.templates.list(
            name: self.name,
            ElasticElasticsearchContracts1.Cat.Templates.Request.ListNameQuery(h: h, s: s, local: local, masterTimeout: masterTimeout, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
