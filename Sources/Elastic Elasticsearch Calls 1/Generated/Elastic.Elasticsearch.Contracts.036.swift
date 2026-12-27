public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Plugins: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var plugins: Elastic.Elasticsearch.Path.Cat.Plugins { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Plugins {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatPluginsColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        includeBootstrap: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Plugins.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Plugins.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatPluginsPluginsRecord] {
        try await self.contract.cat.plugins.list(
            ElasticElasticsearchContracts1.Cat.Plugins.Request.ListQuery(
                h: h,
                s: s,
                includeBootstrap: includeBootstrap,
                local: local,
                masterTimeout: masterTimeout,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
