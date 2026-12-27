public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct ScriptLanguage: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var scriptLanguage: Elastic.Elasticsearch.Path.ScriptLanguage { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.ScriptLanguage {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.ScriptLanguage.Reply.Get { try await self.contract.scriptLanguage.get() }
}
