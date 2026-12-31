public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct Context: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
        package let context: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func context(_ id: String, _ context: String) -> Elastic.Elasticsearch.Path.Context { .init(contract: contract, id: id, context: context) }
}

extension Elastic.Elasticsearch.Path.Context {
    public func post(
        script: Elastic.Elasticsearch.StoredScript,
        context: String? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.scripts.post(
            id: self.id,
            context: self.context,
            ElasticElasticsearchContracts2.Scripts.Request.PostIdContextQuery(context: context, masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts2.Scripts.Request.PostIdContext(script: script)
        )
    }

    public func replace(
        script: Elastic.Elasticsearch.StoredScript,
        context: String? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.scripts.replace(
            id: self.id,
            context: self.context,
            ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdContextQuery(context: context, masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdContext(script: script)
        )
    }
}
