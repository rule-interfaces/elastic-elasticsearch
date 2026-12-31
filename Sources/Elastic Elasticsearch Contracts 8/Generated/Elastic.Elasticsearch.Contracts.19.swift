import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts8.Watcher.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Execute: Execute.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                id: String,
                _ query: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionIdQuery,
                _ request: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.CallAsFunctionId
            func put(
                id: String,
                _ query: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutIdQuery,
                _ request: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.PutId
            func callAsFunction(
                _ query: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.CallAsFunctionQuery
            func put(
                _ query: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery2,
                _ request: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply.PutQuery
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.Id: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_watcher/watch"
        \.id
        "_execute"
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionId.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.PutId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_watcher/watch"
        \.id
        "_execute"
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutId.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_watcher/watch/_execute"
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.PutQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_watcher/watch/_execute"
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIdQuery: Hashable, Sendable, Form.Coded {
        public var debug: Bool?

        public init(debug: Bool? = nil) {
            self.debug = debug
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionId.ActionModes]?
        public var alternativeInput: [String: JSON]?
        public var ignoreCondition: Bool?
        public var recordExecution: Bool?
        public var simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions?
        public var triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent?
        public var watch: Elastic.Elasticsearch.WatcherWatch?

        @inline(never)
        public init(
            actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionId.ActionModes]? = nil,
            alternativeInput: [String: JSON]? = nil,
            ignoreCondition: Bool? = nil,
            recordExecution: Bool? = nil,
            simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions? = nil,
            triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent? = nil,
            watch: Elastic.Elasticsearch.WatcherWatch? = nil
        ) {
            self.actionModes = actionModes
            self.alternativeInput = alternativeInput
            self.ignoreCondition = ignoreCondition
            self.recordExecution = recordExecution
            self.simulatedActions = simulatedActions
            self.triggerData = triggerData
            self.watch = watch
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutIdQuery: Hashable, Sendable, Form.Coded {
        public var debug: Bool?

        public init(debug: Bool? = nil) {
            self.debug = debug
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutId: Hashable, Sendable, JSON.Coded {
        public var actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutId.ActionModes]?
        public var alternativeInput: [String: JSON]?
        public var ignoreCondition: Bool?
        public var recordExecution: Bool?
        public var simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions?
        public var triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent?
        public var watch: Elastic.Elasticsearch.WatcherWatch?

        @inline(never)
        public init(
            actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutId.ActionModes]? = nil,
            alternativeInput: [String: JSON]? = nil,
            ignoreCondition: Bool? = nil,
            recordExecution: Bool? = nil,
            simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions? = nil,
            triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent? = nil,
            watch: Elastic.Elasticsearch.WatcherWatch? = nil
        ) {
            self.actionModes = actionModes
            self.alternativeInput = alternativeInput
            self.ignoreCondition = ignoreCondition
            self.recordExecution = recordExecution
            self.simulatedActions = simulatedActions
            self.triggerData = triggerData
            self.watch = watch
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var debug: Bool?

        public init(debug: Bool? = nil) {
            self.debug = debug
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery.ActionModes]?
        public var alternativeInput: [String: JSON]?
        public var ignoreCondition: Bool?
        public var recordExecution: Bool?
        public var simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions?
        public var triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent?
        public var watch: Elastic.Elasticsearch.WatcherWatch?

        @inline(never)
        public init(
            actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery.ActionModes]? = nil,
            alternativeInput: [String: JSON]? = nil,
            ignoreCondition: Bool? = nil,
            recordExecution: Bool? = nil,
            simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions? = nil,
            triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent? = nil,
            watch: Elastic.Elasticsearch.WatcherWatch? = nil
        ) {
            self.actionModes = actionModes
            self.alternativeInput = alternativeInput
            self.ignoreCondition = ignoreCondition
            self.recordExecution = recordExecution
            self.simulatedActions = simulatedActions
            self.triggerData = triggerData
            self.watch = watch
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery2: Hashable, Sendable, Form.Coded {
        public var debug: Bool?

        public init(debug: Bool? = nil) {
            self.debug = debug
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutQuery: Hashable, Sendable, JSON.Coded {
        public var actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery.ActionModes]?
        public var alternativeInput: [String: JSON]?
        public var ignoreCondition: Bool?
        public var recordExecution: Bool?
        public var simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions?
        public var triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent?
        public var watch: Elastic.Elasticsearch.WatcherWatch?

        @inline(never)
        public init(
            actionModes: [String: ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery.ActionModes]? = nil,
            alternativeInput: [String: JSON]? = nil,
            ignoreCondition: Bool? = nil,
            recordExecution: Bool? = nil,
            simulatedActions: Elastic.Elasticsearch.WatcherSimulatedActions? = nil,
            triggerData: Elastic.Elasticsearch.WatcherScheduleTriggerEvent? = nil,
            watch: Elastic.Elasticsearch.WatcherWatch? = nil
        ) {
            self.actionModes = actionModes
            self.alternativeInput = alternativeInput
            self.ignoreCondition = ignoreCondition
            self.recordExecution = recordExecution
            self.simulatedActions = simulatedActions
            self.triggerData = triggerData
            self.watch = watch
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        public var watchRecord: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord

        @inline(never)
        public init(id: String, watchRecord: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord) {
            self.id = id
            self.watchRecord = watchRecord
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutId: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        public var watchRecord: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord

        @inline(never)
        public init(id: String, watchRecord: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord) {
            self.id = id
            self.watchRecord = watchRecord
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        public var watchRecord: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord

        @inline(never)
        public init(id: String, watchRecord: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord) {
            self.id = id
            self.watchRecord = watchRecord
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutQuery: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        public var watchRecord: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord

        @inline(never)
        public init(id: String, watchRecord: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord) {
            self.id = id
            self.watchRecord = watchRecord
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionId.ActionModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "force_simulate": .forceSimulate
            case "execute": .execute
            case "force_execute": .forceExecute
            case "skip": .skip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .forceSimulate: "force_simulate"
        case .execute: "execute"
        case .forceExecute: "force_execute"
        case .skip: "skip"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionId {
    public enum ActionModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case forceSimulate
        case execute
        case forceExecute
        case skip
        case other(String)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutId.ActionModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "force_simulate": .forceSimulate
            case "execute": .execute
            case "force_execute": .forceExecute
            case "skip": .skip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .forceSimulate: "force_simulate"
        case .execute: "execute"
        case .forceExecute: "force_execute"
        case .skip: "skip"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutId {
    public enum ActionModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case forceSimulate
        case execute
        case forceExecute
        case skip
        case other(String)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery.ActionModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "force_simulate": .forceSimulate
            case "execute": .execute
            case "force_execute": .forceExecute
            case "skip": .skip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .forceSimulate: "force_simulate"
        case .execute: "execute"
        case .forceExecute: "force_execute"
        case .skip: "skip"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.CallAsFunctionQuery {
    public enum ActionModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case forceSimulate
        case execute
        case forceExecute
        case skip
        case other(String)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery.ActionModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "force_simulate": .forceSimulate
            case "execute": .execute
            case "force_execute": .forceExecute
            case "skip": .skip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .forceSimulate: "force_simulate"
        case .execute: "execute"
        case .forceExecute: "force_execute"
        case .skip: "skip"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Execute.RequestValues.PutQuery {
    public enum ActionModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case forceSimulate
        case execute
        case forceExecute
        case skip
        case other(String)
    }
}
