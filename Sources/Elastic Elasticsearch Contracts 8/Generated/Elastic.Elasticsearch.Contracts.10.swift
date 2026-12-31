public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts8.Transform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetTransformIdQuery,
                _ request: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetTransformId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.GetTransformId
            func callAsFunction(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionTransformIdQuery,
                _ request: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionTransformId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.CallAsFunctionTransformId
            func get(
                _ query: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.CallAsFunctionQuery
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Transform.Preview.GetTransformId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_transform"
        \.transformId
        "_preview"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetTransformIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetTransformId.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.TransformId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_transform"
        \.transformId
        "_preview"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionTransformIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionTransformId.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_transform/_preview"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_transform/_preview"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts8.Transform.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTransformIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTransformId: Hashable, Sendable, JSON.Coded {
        public var dest: Elastic.Elasticsearch.TransformDestination?
        public var description: String?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var pivot: Elastic.Elasticsearch.TransformPivot?
        public var source: Elastic.Elasticsearch.TransformSource?
        public var settings: Elastic.Elasticsearch.TransformSettings?
        public var sync: Elastic.Elasticsearch.TransformSyncContainer?
        public var retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer?
        public var latest: Elastic.Elasticsearch.TransformLatest?

        public init(
            dest: Elastic.Elasticsearch.TransformDestination? = nil,
            description: String? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            pivot: Elastic.Elasticsearch.TransformPivot? = nil,
            source: Elastic.Elasticsearch.TransformSource? = nil,
            settings: Elastic.Elasticsearch.TransformSettings? = nil,
            sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
            retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
            latest: Elastic.Elasticsearch.TransformLatest? = nil
        ) {
            self.dest = dest
            self.description = description
            self.frequency = frequency
            self.pivot = pivot
            self.source = source
            self.settings = settings
            self.sync = sync
            self.retentionPolicy = retentionPolicy
            self.latest = latest
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionTransformIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionTransformId: Hashable, Sendable, JSON.Coded {
        public var dest: Elastic.Elasticsearch.TransformDestination?
        public var description: String?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var pivot: Elastic.Elasticsearch.TransformPivot?
        public var source: Elastic.Elasticsearch.TransformSource?
        public var settings: Elastic.Elasticsearch.TransformSettings?
        public var sync: Elastic.Elasticsearch.TransformSyncContainer?
        public var retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer?
        public var latest: Elastic.Elasticsearch.TransformLatest?

        public init(
            dest: Elastic.Elasticsearch.TransformDestination? = nil,
            description: String? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            pivot: Elastic.Elasticsearch.TransformPivot? = nil,
            source: Elastic.Elasticsearch.TransformSource? = nil,
            settings: Elastic.Elasticsearch.TransformSettings? = nil,
            sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
            retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
            latest: Elastic.Elasticsearch.TransformLatest? = nil
        ) {
            self.dest = dest
            self.description = description
            self.frequency = frequency
            self.pivot = pivot
            self.source = source
            self.settings = settings
            self.sync = sync
            self.retentionPolicy = retentionPolicy
            self.latest = latest
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var dest: Elastic.Elasticsearch.TransformDestination?
        public var description: String?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var pivot: Elastic.Elasticsearch.TransformPivot?
        public var source: Elastic.Elasticsearch.TransformSource?
        public var settings: Elastic.Elasticsearch.TransformSettings?
        public var sync: Elastic.Elasticsearch.TransformSyncContainer?
        public var retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer?
        public var latest: Elastic.Elasticsearch.TransformLatest?

        public init(
            dest: Elastic.Elasticsearch.TransformDestination? = nil,
            description: String? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            pivot: Elastic.Elasticsearch.TransformPivot? = nil,
            source: Elastic.Elasticsearch.TransformSource? = nil,
            settings: Elastic.Elasticsearch.TransformSettings? = nil,
            sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
            retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
            latest: Elastic.Elasticsearch.TransformLatest? = nil
        ) {
            self.dest = dest
            self.description = description
            self.frequency = frequency
            self.pivot = pivot
            self.source = source
            self.settings = settings
            self.sync = sync
            self.retentionPolicy = retentionPolicy
            self.latest = latest
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var dest: Elastic.Elasticsearch.TransformDestination?
        public var description: String?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var pivot: Elastic.Elasticsearch.TransformPivot?
        public var source: Elastic.Elasticsearch.TransformSource?
        public var settings: Elastic.Elasticsearch.TransformSettings?
        public var sync: Elastic.Elasticsearch.TransformSyncContainer?
        public var retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer?
        public var latest: Elastic.Elasticsearch.TransformLatest?

        public init(
            dest: Elastic.Elasticsearch.TransformDestination? = nil,
            description: String? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            pivot: Elastic.Elasticsearch.TransformPivot? = nil,
            source: Elastic.Elasticsearch.TransformSource? = nil,
            settings: Elastic.Elasticsearch.TransformSettings? = nil,
            sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
            retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
            latest: Elastic.Elasticsearch.TransformLatest? = nil
        ) {
            self.dest = dest
            self.description = description
            self.frequency = frequency
            self.pivot = pivot
            self.source = source
            self.settings = settings
            self.sync = sync
            self.retentionPolicy = retentionPolicy
            self.latest = latest
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Transform.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTransformId: Hashable, Sendable, JSON.Coded {
        public var generatedDestIndex: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexState>
        public var preview: [JSON]

        public init(generatedDestIndex: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexState>, preview: [JSON]) {
            self.generatedDestIndex = generatedDestIndex
            self.preview = preview
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionTransformId: Hashable, Sendable, JSON.Coded {
        public var generatedDestIndex: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexState>
        public var preview: [JSON]

        public init(generatedDestIndex: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexState>, preview: [JSON]) {
            self.generatedDestIndex = generatedDestIndex
            self.preview = preview
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var generatedDestIndex: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexState>
        public var preview: [JSON]

        public init(generatedDestIndex: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexState>, preview: [JSON]) {
            self.generatedDestIndex = generatedDestIndex
            self.preview = preview
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Preview.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var generatedDestIndex: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexState>
        public var preview: [JSON]

        public init(generatedDestIndex: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexState>, preview: [JSON]) {
            self.generatedDestIndex = generatedDestIndex
            self.preview = preview
        }
    }
}
