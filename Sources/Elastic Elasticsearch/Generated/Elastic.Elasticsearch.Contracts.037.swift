public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Elastic.Elasticsearch.Path.Application.Collection {
    public struct EventType: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let collectionName: String
        package let eventType: String
    }
}

extension Elastic.Elasticsearch.Path.Application.Collection {
    public func eventType(_ eventType: String) -> Elastic.Elasticsearch.Path.Application.Collection.EventType { .init(contract: contract, collectionName: collectionName, eventType: eventType) }
}

extension Elastic.Elasticsearch.Path.Application.Collection.EventType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        _ query: ElasticElasticsearchContracts6.Application.Analytics.Event.Request.UpdateQuery,
        _ request: JSON
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.UpdateReply {
        try await self.contract.application.analytics.event.update(collectionName: self.collectionName, eventType: self.eventType, query, request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func updateReply(
        _ query: ElasticElasticsearchContracts6.Application.Analytics.Event.Request.UpdateQuery,
        _ request: JSON
    ) async throws(Elastic.Elasticsearch.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, ElasticElasticsearchContracts6.Application.Analytics.Event.Reply.UpdateReply> {
        try await self.contract.application.analytics.event.update(collectionName: self.collectionName, eventType: self.eventType, query, request)
    }
}
