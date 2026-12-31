public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.TransformStep {
    public struct Preview: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let transformId: String
    }
}

extension Elastic.Elasticsearch.Path.TransformStep {
    public var preview: Elastic.Elasticsearch.Path.TransformStep.Preview { .init(contract: contract, transformId: transformId) }
}

extension Elastic.Elasticsearch.Path.TransformStep.Preview {
    public func get(
        timeout: String? = nil,
        dest: Elastic.Elasticsearch.TransformDestination? = nil,
        description: String? = nil,
        frequency: Elastic.Elasticsearch.Duration? = nil,
        pivot: Elastic.Elasticsearch.TransformPivot? = nil,
        source: Elastic.Elasticsearch.TransformSource? = nil,
        settings: Elastic.Elasticsearch.TransformSettings? = nil,
        sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
        retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
        latest: Elastic.Elasticsearch.TransformLatest? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.GetTransformId {
        try await self.contract.transform.preview.get(
            transformId: self.transformId,
            ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetTransformIdQuery(timeout: timeout),
            ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetTransformId(
                dest: dest,
                description: description,
                frequency: frequency,
                pivot: pivot,
                source: source,
                settings: settings,
                sync: sync,
                retentionPolicy: retentionPolicy,
                latest: latest
            )
        )
    }

    public func callAsFunction(
        timeout: String? = nil,
        dest: Elastic.Elasticsearch.TransformDestination? = nil,
        description: String? = nil,
        frequency: Elastic.Elasticsearch.Duration? = nil,
        pivot: Elastic.Elasticsearch.TransformPivot? = nil,
        source: Elastic.Elasticsearch.TransformSource? = nil,
        settings: Elastic.Elasticsearch.TransformSettings? = nil,
        sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
        retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
        latest: Elastic.Elasticsearch.TransformLatest? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.CallAsFunctionTransformId {
        try await self.contract.transform.preview(
            transformId: self.transformId,
            ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionTransformIdQuery(timeout: timeout),
            ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionTransformId(
                dest: dest,
                description: description,
                frequency: frequency,
                pivot: pivot,
                source: source,
                settings: settings,
                sync: sync,
                retentionPolicy: retentionPolicy,
                latest: latest
            )
        )
    }
}
