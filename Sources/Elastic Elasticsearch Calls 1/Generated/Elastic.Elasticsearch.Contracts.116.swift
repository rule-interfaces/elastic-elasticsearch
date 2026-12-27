public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Query {
    public struct View: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Query {
    public var view: Elastic.Elasticsearch.Path.Query.View { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Query.View {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.View.Reply.Get { try await self.contract.query.view.get() }
}
