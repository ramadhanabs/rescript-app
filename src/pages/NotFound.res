@react.component
let make = () => {
  <div className="min-h-screen bg-claude-cream flex items-center justify-center">
    <div className="text-center px-4">
      <div className="text-7xl mb-6">{React.string("🔍")}</div>
      <h1 className="text-4xl font-semibold text-claude-charcoal mb-4">
        {React.string("Page Not Found")}
      </h1>
      <p className="text-lg text-claude-gray-medium mb-8">
        {React.string("The page you're looking for doesn't exist.")}
      </p>
      <button
        onClick={_ => RescriptReactRouter.push("/")}
        className="bg-claude-orange hover:bg-claude-orange-dark text-white px-8 py-3 rounded-xl font-medium text-base transition-all duration-150 shadow-md hover:shadow-lg">
        {React.string("Go to Home")}
      </button>
    </div>
  </div>
}
