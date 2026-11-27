local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

-- PHP snippets
ls.add_snippets("php", {
	s("db", {
		t("$conn = mysqli_connect("),
		i(1, '"127.0.0.1"'),
		t(", "),
		i(2, '"root"'),
		t(", "),
		i(3, '""'),
		t(", "),
		i(4, '"database_name"'),
		t({ ");", "", "if (!$conn) {", '    die("Connection failed: " . mysqli_connect_error());', "}" }),
		i(0),
	}),

	s("query", {
		t('$query = "SELECT * FROM '),
		i(1, "table_name"),
		t('";'),
		t({ "", "$result = mysqli_query($conn, $query);" }),
		i(0),
	}),

	s("foreach", {
		t("foreach ($"),
		i(1, "items"),
		t(" as $"),
		i(2, "item"),
		t({ ") {", "    " }),
		i(0),
		t({ "", "}" }),
	}),

	s("if", {
		t("if ("),
		i(1, "$condition"),
		t({ ") {", "    " }),
		i(0),
		t({ "", "}" }),
	}),

	s("get", {
		t('$id = intval($_GET["'),
		i(1, "id"),
		t('"]);'),
		i(0),
	}),
})

-- C# snippets (Neovim filetype: cs)
ls.add_snippets("cs", {
	s("class", {
		t("public class "),
		i(1, "ClassName"),
		t({ "", "{", "    " }),
		i(0),
		t({ "", "}" }),
	}),

	s("prop", {
		t("public "),
		i(1, "string"),
		t(" "),
		i(2, "Name"),
		t(" { get; set; }"),
		i(0),
	}),

	s("ctor", {
		t("public "),
		i(1, "ClassName"),
		t("("),
		i(2, ""),
		t({ ")", "{", "    " }),
		i(0),
		t({ "", "}" }),
	}),

	s("foreach", {
		t("foreach (var "),
		i(1, "item"),
		t(" in "),
		i(2, "items"),
		t({ ")", "{", "    " }),
		i(0),
		t({ "", "}" }),
	}),

	s("trycatch", {
		t({ "try", "{", "    " }),
		i(1),
		t({ "", "}", "catch (Exception ex)", "{", "    " }),
		i(0),
		t({ "", "}" }),
	}),

	s("cw", {
		t("Console.WriteLine("),
		i(1),
		t(");"),
		i(0),
	}),

	s("ci", {
		t("Console.Write("),
		i(1),
		t(");"),
		i(0),
	}),

	s("cr", {
		t("Console.ReadLine()"),
		i(0),
	}),

	s("readkey", {
		t("Console.ReadKey();"),
		i(0),
	}),

	s("cl", {
		t("Console.Clear();"),
		i(0),
	}),

	s("ce", {
		t("Console.Error.WriteLine("),
		i(1),
		t(");"),
		i(0),
	}),

	s("parse", {
		t("int.Parse("),
		i(1, "input"),
		t(")"),
		i(0),
	}),

	s("tryparse", {
		t("int.TryParse("),
		i(1, "input"),
		t(", out var "),
		i(2, "number"),
		t(")"),
		i(0),
	}),

	s("tostring", {
		t(".ToString()"),
		i(0),
	}),
})
