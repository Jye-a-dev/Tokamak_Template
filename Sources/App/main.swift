#if canImport(JavaScriptEventLoop)
  import JavaScriptEventLoop
  JavaScriptEventLoop.installGlobalExecutor()
#endif

TokamakTemplateApp.main()
