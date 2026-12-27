public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct ScriptContext: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var scriptContext: Elastic.Elasticsearch.Path.ScriptContext { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.ScriptContext {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.ScriptContext.Reply.Get { try await self.contract.scriptContext.get() }
}
