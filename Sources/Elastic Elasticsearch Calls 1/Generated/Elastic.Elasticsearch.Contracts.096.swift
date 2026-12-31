public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Scripts.Painless {
    public struct Execute: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Scripts.Painless {
    public var execute: Elastic.Elasticsearch.Path.Scripts.Painless.Execute { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Scripts.Painless.Execute {
    public func get(
        context: ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.Get.Context? = nil,
        contextSetup: Elastic.Elasticsearch.ScriptsPainlessExecutePainlessContextSetup? = nil,
        script: Elastic.Elasticsearch.Script? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Scripts.Painless.Execute.Reply.Get {
        try await self.contract.scripts.painless.execute.get(ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.Get(context: context, contextSetup: contextSetup, script: script))
    }

    public func callAsFunction(
        context: ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.CallAsFunction.Context? = nil,
        contextSetup: Elastic.Elasticsearch.ScriptsPainlessExecutePainlessContextSetup? = nil,
        script: Elastic.Elasticsearch.Script? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Scripts.Painless.Execute.Reply.CallAsFunction {
        try await self.contract.scripts.painless.execute(
            ElasticElasticsearchContracts2.Scripts.Painless.Execute.RequestValues.CallAsFunction(context: context, contextSetup: contextSetup, script: script)
        )
    }
}
