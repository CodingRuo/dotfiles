-- angularls nur in echten Angular-Workspaces (angular.json/nx.json), nicht in jedem TS-Projekt
return {
  {
    "neovim/nvim-lspconfig",
    opts = { servers = { angularls = { workspace_required = true } } },
  },
}
