public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct ComponentTemplates: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var componentTemplates: Elastic.Elasticsearch.Path.Cat.ComponentTemplates { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.ComponentTemplates {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatComponentColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatComponentTemplatesComponentTemplate] {
        try await self.contract.cat.componentTemplates.list(
            ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery(h: h, s: s, local: local, masterTimeout: masterTimeout, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
