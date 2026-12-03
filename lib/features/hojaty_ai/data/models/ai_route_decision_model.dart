import 'package:hojaty/features/hojaty_ai/data/models/ai_tool_call_model.dart';

enum AiRouteDecisionType {
  /// Natural conversational reply (greetings, thanks, app capabilities, off-topic).
  directReply,

  /// One or more in-app tool calls to dispatch via AppActionDispatcher.
  toolCalls,

  /// Islamic knowledge question requiring RAG retrieval before grounded generation.
  ragSearch,

  /// Routing API failed or timed out — fall back to local router / offline flow.
  fallback,
}

class AiRouteDecisionModel {
  final AiRouteDecisionType type;
  final String? replyText;
  final List<AiToolCallModel> toolCalls;
  final String? standaloneQuery;
  final bool isSingleSource;

  const AiRouteDecisionModel({
    required this.type,
    this.replyText,
    this.toolCalls = const [],
    this.standaloneQuery,
    this.isSingleSource = false,
  });

  const AiRouteDecisionModel.directReply(String text)
      : type = AiRouteDecisionType.directReply,
        replyText = text,
        toolCalls = const [],
        standaloneQuery = null,
        isSingleSource = false;

  const AiRouteDecisionModel.toolCalls(List<AiToolCallModel> calls)
      : type = AiRouteDecisionType.toolCalls,
        replyText = null,
        toolCalls = calls,
        standaloneQuery = null,
        isSingleSource = false;

  const AiRouteDecisionModel.ragSearch({
    required String query,
    required this.isSingleSource,
  })  : type = AiRouteDecisionType.ragSearch,
        replyText = null,
        toolCalls = const [],
        standaloneQuery = query;

  const AiRouteDecisionModel.fallback()
      : type = AiRouteDecisionType.fallback,
        replyText = null,
        toolCalls = const [],
        standaloneQuery = null,
        isSingleSource = false;
}

