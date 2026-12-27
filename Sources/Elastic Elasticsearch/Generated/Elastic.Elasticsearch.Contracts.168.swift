public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Watcher.Watch {
    public struct Execute: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch {
    public var execute: Elastic.Elasticsearch.Path.Watcher.Watch.Execute { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Watcher.Watch.Execute {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.CallAsFunctionQuery {
        try await self.contract.watcher.watch.execute(query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery2,
        _ request: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.PutQuery {
        try await self.contract.watcher.watch.execute.put(query, request)
    }
}
