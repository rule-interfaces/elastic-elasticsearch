public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Watcher.Watch.Item {
    public struct Execute: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch.Item {
    public var execute: Elastic.Elasticsearch.Path.Watcher.Watch.Item.Execute { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch.Item.Execute {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionIdQuery,
        _ request: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.CallAsFunctionId {
        try await self.contract.watcher.watch.execute(id: self.id, query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutIdQuery,
        _ request: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.PutId {
        try await self.contract.watcher.watch.execute.put(id: self.id, query, request)
    }
}
