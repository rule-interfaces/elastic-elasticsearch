public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Watcher.Watch {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Watcher.Watch.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Get { try await self.contract.watcher.watch.get(id: self.id) }

    public func post(
        _ query: ElasticElasticsearchContracts8.Watcher.Watch.Request.PostQuery,
        _ request: ElasticElasticsearchContracts8.Watcher.Watch.Request.Post
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Post {
        try await self.contract.watcher.watch.post(id: self.id, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts8.Watcher.Watch.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts8.Watcher.Watch.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Replace {
        try await self.contract.watcher.watch.replace(id: self.id, query, request)
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Delete { try await self.contract.watcher.watch.delete(id: self.id) }
}
