public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Aliases {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Aliases {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Cat.Aliases.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Cat.Aliases.Item {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatAliasesColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Aliases.Request.ListNameQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Aliases.Request.ListNameQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatAliasesAliasesRecord] {
        try await self.contract.cat.aliases.list(
            name: self.name,
            ElasticElasticsearchContracts1.Cat.Aliases.Request.ListNameQuery(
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
