-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
	-- treesitter
	use{'nvim-treesitter/nvim-treesitter', run=":TSUpdate"}
  	 -- Packer can manage itself
	  use 'wbthomason/packer.nvim'
	  use {
		  'nvim-telescope/telescope.nvim', tag = '0.2.0',
		  -- or                            , branch = '0.1.x',
		  requires = { {'nvim-lua/plenary.nvim'} }
	  }	

	  -- csv formater 
	  use{'hat0uma/csvview.nvim'}
	  --color themes
	  use({ 'kepano/flexoki-neovim', as = 'flexoki' })
	  use({ 'bluz71/vim-moonfly-colors', as = 'moonfly' })

	  use('nvim-lua/plenary.nvim')
	  use('ThePrimeagen/harpoon')
	  use('mbbill/undotree')
	  --lsp config
	  use("mason-org/mason-lspconfig.nvim")
	  use("mason-org/mason.nvim")
	  use("neovim/nvim-lspconfig")
	  use("hrsh7th/nvim-cmp")
	  use("hrsh7th/cmp-nvim-lsp")

	  --lualine 
	  use {
		  'nvim-lualine/lualine.nvim',
		  requires = { 'nvim-tree/nvim-web-devicons', opt = true }
	  }

	  --Commenting
	  use {
		  'numToStr/Comment.nvim',
		  config = function()
			  require('Comment').setup()
		  end
	  }

	  -- copiolt
	  use{"github/copilot.vim"}

	  --obsidain
	  vim.pack.add {
		  {
			  src = "https://github.com/obsidian-nvim/obsidian.nvim",
			  version = vim.version.range "*", -- use latest release, remove to use latest commit
		  },
	  }

	  require("obsidian").setup {
		  legacy_commands = false, -- this will be removed in 4.0.0
		  workspaces = {
			  {
				  name = "personal",
				  path = "~/notes",
			  },
		  },
		  templates = {
			  folder = "templates",
			  date_format = "%d-%m-%Y",
			  time_format = "%H:%M",
		  },
	  }


end)
