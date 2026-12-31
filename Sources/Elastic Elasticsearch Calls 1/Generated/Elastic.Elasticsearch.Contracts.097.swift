public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Scripts {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Scripts {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Scripts.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Scripts.Item {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Scripts.Reply.Get {
        try await self.contract.scripts.get(id: self.id, ElasticElasticsearchContracts2.Scripts.Request.GetQuery(masterTimeout: masterTimeout))
    }

    public func post(
        script: Elastic.Elasticsearch.StoredScript,
        context: String? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.scripts.post(
            id: self.id,
            ElasticElasticsearchContracts2.Scripts.Request.PostIdQuery2(context: context, masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts2.Scripts.Request.PostIdQuery(script: script)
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
            ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdQuery2(context: context, masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts2.Scripts.Request.ReplaceIdQuery(script: script)
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.scripts.delete(id: self.id, ElasticElasticsearchContracts2.Scripts.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
