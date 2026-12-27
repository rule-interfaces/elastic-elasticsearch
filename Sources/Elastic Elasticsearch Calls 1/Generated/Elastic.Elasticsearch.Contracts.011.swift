public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Aliases: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var aliases: Elastic.Elasticsearch.Path.Cat.Aliases { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Aliases {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatAliasesColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Aliases.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Aliases.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatAliasesAliasesRecord] {
        try await self.contract.cat.aliases.list(
            ElasticElasticsearchContracts1.Cat.Aliases.Request.ListQuery(
                h: h,
                s: s,
                expandWildcards: expandWildcards,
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
