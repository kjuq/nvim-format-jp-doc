-- TODO: Dot repeat of Visual mode is not implemented yet

local M = {}

---@alias kjuq.formatJpDoc.mapping table<string, string>

---@class kjuq.formatJpDoc.opts
---@field cmd string
---@field maps kjuq.formatJpDoc.mapping

---@type kjuq.formatJpDoc.mapping
local maps = {
	-- [ [[、]] ] = [[,]],
	-- [ [[。]] ] = [[.]],
	[ [[　]] ] = [[ ]], -- full-width space
	[ [[，]] ] = [[、]],
	[ [[．]] ] = [[。]],
	[ [[（]] ] = [[(]],
	[ [[）]] ] = [[)]],
	[ [[：]] ] = [[:]],

	[ [[１]] ] = [[1]],
	[ [[２]] ] = [[2]],
	[ [[３]] ] = [[3]],
	[ [[４]] ] = [[4]],
	[ [[５]] ] = [[5]],
	[ [[６]] ] = [[6]],
	[ [[７]] ] = [[7]],
	[ [[８]] ] = [[8]],
	[ [[９]] ] = [[9]],
	[ [[０]] ] = [[0]],

	[ [[①]] ] = [[1]],
	[ [[②]] ] = [[2]],
	[ [[③]] ] = [[3]],
	[ [[④]] ] = [[4]],
	[ [[⑤]] ] = [[5]],
	[ [[⑥]] ] = [[6]],
	[ [[⑦]] ] = [[7]],
	[ [[⑧]] ] = [[8]],
	[ [[⑨]] ] = [[9]],
	[ [[⑩]] ] = [[10]],
	[ [[⑪]] ] = [[11]],
	[ [[⑫]] ] = [[12]],
	[ [[⑬]] ] = [[13]],
	[ [[⑭]] ] = [[14]],
	[ [[⑮]] ] = [[15]],
	[ [[⑯]] ] = [[16]],
	[ [[⑰]] ] = [[17]],
	[ [[⑱]] ] = [[18]],
	[ [[⑲]] ] = [[19]],
	[ [[⑳]] ] = [[20]],

	[ [[⑴]] ] = [[(1)]],
	[ [[⑵]] ] = [[(2)]],
	[ [[⑶]] ] = [[(3)]],
	[ [[⑷]] ] = [[(4)]],
	[ [[⑸]] ] = [[(5)]],
	[ [[⑹]] ] = [[(6)]],
	[ [[⑺]] ] = [[(7)]],
	[ [[⑻]] ] = [[(8)]],
	[ [[⑼]] ] = [[(9)]],
	[ [[⑽]] ] = [[(10)]],
	[ [[⑾]] ] = [[(11)]],
	[ [[⑿]] ] = [[(12)]],
	[ [[⒀]] ] = [[(13)]],
	[ [[⒁]] ] = [[(14)]],
	[ [[⒂]] ] = [[(15)]],
	[ [[⒃]] ] = [[(16)]],
	[ [[⒄]] ] = [[(17)]],
	[ [[⒅]] ] = [[(18)]],
	[ [[⒆]] ] = [[(19)]],
	[ [[⒇]] ] = [[(20)]],

	[ [[⒈]] ] = [[1.]],
	[ [[⒉]] ] = [[2.]],
	[ [[⒊]] ] = [[3.]],
	[ [[⒋]] ] = [[4.]],
	[ [[⒌]] ] = [[5.]],
	[ [[⒍]] ] = [[6.]],
	[ [[⒎]] ] = [[7.]],
	[ [[⒏]] ] = [[8.]],
	[ [[⒐]] ] = [[9.]],
	[ [[⒑]] ] = [[10.]],
	[ [[⒒]] ] = [[11.]],
	[ [[⒓]] ] = [[12.]],
	[ [[⒔]] ] = [[13.]],
	[ [[⒕]] ] = [[14.]],
	[ [[⒖]] ] = [[15.]],
	[ [[⒗]] ] = [[16.]],
	[ [[⒘]] ] = [[17.]],
	[ [[⒙]] ] = [[18.]],
	[ [[⒚]] ] = [[19.]],
	[ [[⒛]] ] = [[20.]],

	[ [[⒜]] ] = [[(a)]],
	[ [[⒝]] ] = [[(b)]],
	[ [[⒞]] ] = [[(c)]],
	[ [[⒟]] ] = [[(d)]],
	[ [[⒠]] ] = [[(e)]],
	[ [[⒡]] ] = [[(f)]],
	[ [[⒢]] ] = [[(g)]],
	[ [[⒣]] ] = [[(h)]],
	[ [[⒤]] ] = [[(i)]],
	[ [[⒥]] ] = [[(j)]],
	[ [[⒦]] ] = [[(k)]],
	[ [[⒧]] ] = [[(l)]],
	[ [[⒨]] ] = [[(m)]],
	[ [[⒩]] ] = [[(n)]],
	[ [[⒪]] ] = [[(o)]],
	[ [[⒫]] ] = [[(p)]],
	[ [[⒬]] ] = [[(q)]],
	[ [[⒭]] ] = [[(r)]],
	[ [[⒮]] ] = [[(s)]],
	[ [[⒯]] ] = [[(t)]],
	[ [[⒰]] ] = [[(u)]],
	[ [[⒱]] ] = [[(v)]],
	[ [[⒲]] ] = [[(w)]],
	[ [[⒳]] ] = [[(x)]],
	[ [[⒴]] ] = [[(y)]],
	[ [[⒵]] ] = [[(z)]],

	[ [[Ⓐ]] ] = [[a]],
	[ [[Ⓑ]] ] = [[b]],
	[ [[Ⓒ]] ] = [[c]],
	[ [[Ⓓ]] ] = [[d]],
	[ [[Ⓔ]] ] = [[e]],
	[ [[Ⓕ]] ] = [[f]],
	[ [[Ⓖ]] ] = [[g]],
	[ [[Ⓗ]] ] = [[h]],
	[ [[Ⓘ]] ] = [[i]],
	[ [[Ⓙ]] ] = [[j]],
	[ [[Ⓚ]] ] = [[k]],
	[ [[Ⓛ]] ] = [[l]],
	[ [[Ⓜ]] ] = [[m]],
	[ [[Ⓝ]] ] = [[n]],
	[ [[Ⓞ]] ] = [[o]],
	[ [[Ⓟ]] ] = [[p]],
	[ [[Ⓠ]] ] = [[q]],
	[ [[Ⓡ]] ] = [[r]],
	[ [[Ⓢ]] ] = [[s]],
	[ [[Ⓣ]] ] = [[t]],
	[ [[Ⓤ]] ] = [[u]],
	[ [[Ⓥ]] ] = [[v]],
	[ [[Ⓦ]] ] = [[w]],
	[ [[Ⓧ]] ] = [[x]],
	[ [[Ⓨ]] ] = [[y]],
	[ [[Ⓩ]] ] = [[z]],

	[ [[ⓐ]] ] = [[a]],
	[ [[ⓑ]] ] = [[b]],
	[ [[ⓒ]] ] = [[c]],
	[ [[ⓓ]] ] = [[d]],
	[ [[ⓔ]] ] = [[e]],
	[ [[ⓕ]] ] = [[f]],
	[ [[ⓖ]] ] = [[g]],
	[ [[ⓗ]] ] = [[h]],
	[ [[ⓘ]] ] = [[i]],
	[ [[ⓙ]] ] = [[j]],
	[ [[ⓚ]] ] = [[k]],
	[ [[ⓛ]] ] = [[l]],
	[ [[ⓜ]] ] = [[m]],
	[ [[ⓝ]] ] = [[n]],
	[ [[ⓞ]] ] = [[o]],
	[ [[ⓟ]] ] = [[p]],
	[ [[ⓠ]] ] = [[q]],
	[ [[ⓡ]] ] = [[r]],
	[ [[ⓢ]] ] = [[s]],
	[ [[ⓣ]] ] = [[t]],
	[ [[ⓤ]] ] = [[u]],
	[ [[ⓥ]] ] = [[v]],
	[ [[ⓦ]] ] = [[w]],
	[ [[ⓧ]] ] = [[x]],
	[ [[ⓨ]] ] = [[y]],
	[ [[ⓩ]] ] = [[z]],

	[ [[⓿]] ] = [[0]],
	[ [[⓫]] ] = [[11]],
	[ [[⓬]] ] = [[12]],
	[ [[⓭]] ] = [[13]],
	[ [[⓮]] ] = [[14]],
	[ [[⓯]] ] = [[15]],
	[ [[⓰]] ] = [[16]],
	[ [[⓱]] ] = [[17]],
	[ [[⓲]] ] = [[18]],
	[ [[⓳]] ] = [[19]],
	[ [[⓴]] ] = [[20]],

	[ [[⓪]] ] = [[0]],
	[ [[⓵]] ] = [[1]],
	[ [[⓶]] ] = [[2]],
	[ [[⓷]] ] = [[3]],
	[ [[⓸]] ] = [[4]],
	[ [[⓹]] ] = [[5]],
	[ [[⓺]] ] = [[6]],
	[ [[⓻]] ] = [[7]],
	[ [[⓼]] ] = [[8]],
	[ [[⓽]] ] = [[9]],
	[ [[⓾]] ] = [[10]],

	[ [[‘]] ] = [[']],
	[ [[’]] ] = [[']],
	[ [[‚]] ] = [[']],
	[ [[‛]] ] = [[']],
	[ [[“]] ] = [["]],
	[ [[”]] ] = [["]],
	[ [[„]] ] = [["]],
	[ [[‟]] ] = [["]],
	[ [[Ⅰ]] ] = [[I]],
	[ [[Ⅱ]] ] = [[II]],
	[ [[Ⅲ]] ] = [[III]],
	[ [[Ⅳ]] ] = [[IV]],
	[ [[Ⅴ]] ] = [[V]],
	[ [[Ⅵ]] ] = [[VI]],
	[ [[Ⅶ]] ] = [[VII]],
	[ [[Ⅷ]] ] = [[VIII]],
	[ [[Ⅸ]] ] = [[IX]],
	[ [[Ⅹ]] ] = [[X]],
	[ [[Ⅺ]] ] = [[XI]],
	[ [[Ⅻ]] ] = [[XII]],
	[ [[ⅰ]] ] = [[i]],
	[ [[ⅱ]] ] = [[ii]],
	[ [[ⅲ]] ] = [[iii]],
	[ [[ⅳ]] ] = [[iv]],
	[ [[ⅴ]] ] = [[v]],
	[ [[ⅵ]] ] = [[vi]],
	[ [[ⅶ]] ] = [[vii]],
	[ [[ⅷ]] ] = [[viii]],
	[ [[ⅸ]] ] = [[ix]],
	[ [[ⅹ]] ] = [[x]],
	[ [[ⅺ]] ] = [[xi]],
	[ [[ⅻ]] ] = [[xii]],
	[ [[㈠]] ] = [[(一)]],
	[ [[㈡]] ] = [[(二)]],
	[ [[㈢]] ] = [[(三)]],
	[ [[㈣]] ] = [[(四)]],
	[ [[㈤]] ] = [[(五)]],
	[ [[㈥]] ] = [[(六)]],
	[ [[㈦]] ] = [[(七)]],
	[ [[㈧]] ] = [[(八)]],
	[ [[㈨]] ] = [[(九)]],
}

---@class kjuq.formatJpDoc.opts
local opts = {
	maps = maps,
	cmd = 'KjuqJpSpacing',
}

---@param pat string
---@param sub string
---@param start integer
---@param stop integer
local function substitute_multibyte(pat, sub, start, stop)
	vim.cmd(string.format([[ %d,%d s/%s/%s/ge ]], start, stop, pat, sub))
end

---@param mappings kjuq.formatJpDoc.mapping
---@param start integer
---@param stop integer
local function substitute_all_multibytes(mappings, start, stop)
	local reg_bak = vim.fn.getreg('/')
	for pat, sub in pairs(mappings) do
		substitute_multibyte(pat, sub, start, stop)
	end
	vim.fn.setreg('/', reg_bak)
end

---@param start integer
---@param stop integer
local function substitute_spaces(start, stop)
	-- 可読性が最悪だ \(^o^)/
	local reg_bak = vim.fn.getreg('/')
	-- local latin = [=[\[0-9A-Za-z\-=`\/,.;\_+~?|!@#$%%^&*]]=]
	local alphanum = [=[0-9A-Za-z]=]
	local symbol = [=[-=`/\,.;_+~?|!@#$%%^&*]=]
	local latinwd = string.format([=[\[%s]\[%s%s]\*\[%s]]=], alphanum, alphanum, symbol, alphanum)
	local japanese = [=[ぁ-んァ-ヶ一-龠]=]
	local open = [=[\[<([{]\+]=]
	local close = [=[\[>)}\]:]\+]=]
	vim.cmd(string.format([=[ %d,%d s/\V\(%s\)\ze\[%s]/\1 /ge ]=], start, stop, latinwd, japanese))
	vim.cmd(string.format([=[ %d,%d s/\V\[%s]\zs\(%s\)/ \1/ge ]=], start, stop, japanese, latinwd))
	vim.cmd(string.format([=[ %d,%d s/\V\(%s\)\ze\[%s]/\1 /ge ]=], start, stop, close, japanese))
	vim.cmd(string.format([=[ %d,%d s/\V\[%s]\zs\(%s\)/ \1/ge ]=], start, stop, japanese, open))
	vim.cmd(string.format([=[ %d,%d s/\V\S\zs\s\+/ /ge ]=], start, stop))
	vim.fn.setreg('/', reg_bak)
	vim.cmd.nohlsearch()
end

local function init()
	vim.api.nvim_create_user_command(opts.cmd, function(args)
		substitute_spaces(args.line1, args.line2)
		substitute_all_multibytes(opts.maps, args.line1, args.line2)
	end, { range = true })
	---@diagnostic disable-next-line: duplicate-set-field
	function _G.kjuq_jp_spacing()
		local lnum, col = vim.fn.line('.'), vim.fn.col('.') - 1
		vim.cmd(string.format([[ '[,'] %s ]], opts.cmd))
		vim.api.nvim_win_set_cursor(0, { lnum, col })
	end
end

function M.map()
	local mode = vim.api.nvim_get_mode().mode:sub(1, 1)
	if not vim.tbl_contains({ 'n', 'v', 'V' }, mode) then
		vim.notify('kjuq/JP-spacing: Unexpected mode detected', vim.log.levels.ERROR)
		return nil
	end
	if mode == 'n' then
		vim.o.operatorfunc = 'v:lua._G.kjuq_jp_spacing'
		return 'g@'
	elseif mode == 'v' or mode == 'V' then
		vim.o.operatorfunc = nil
		return string.format([[:%s<CR>]], opts.cmd)
	end
end

---@param user_opts kjuq.formatJpDoc.opts?
function M.setup(user_opts)
	if user_opts then
		opts = vim.tbl_deep_extend('force', opts, user_opts)
	end
	init()
	vim.keymap.set({ 'n', 'x' }, '<Space>cj', M.map, { expr = true, desc = 'Format EN and JP' })
end

return M
