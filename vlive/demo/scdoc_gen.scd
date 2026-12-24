
(
~parse_scnode = { arg node, fun;
	fun.(node);
	node.children.do { arg child; ~parse_scnode.(child, fun) };
};
~gen_method_doc = { arg classname, methodname;
	var body, args;
	var str = "";
	var cmethod = SCDoc.getMethodDoc("SCDoc", "*getMethodDoc");
	cmethod.debug("cmethod");
	//body = cmethod.children[1];
	//body.debug("body");
	//args = body.children.detect({ arg node; node.id == \ARGUMENTS });
	//args.debug("args");
	//args.do { arg item, idx;
		//str = str ++ "---@param: %s\n".format(item.children.detect({ arg node; node.id == \PROSE }).children.detect({ arg node; node.id == \TEXT }).text);
		
	//};
	~node_to_text = { arg node;
		var text = ( node.text ?? { "" } ) ++ ( node.children ?? { [] } ).collect(~node_to_text).join("");
		text;
	};
	~parse_scnode.(cmethod, { arg node;
		node.id.asCompileString.debug("node id");
		if(node.id == \ARGUMENT) {
			str = str ++ "---@param: %s\n".format(~node_to_text.(node))
		}
	});
	str;
	//~node_to_text.(cmethod);
};
~gen_method_doc.()
)
[].join("")

SCDocNode
Sin

// clean version
(
~gen_method_doc = { arg classname, methodname;
	var body, args;
	var str = "";
	var cmethod = SCDoc.getMethodDoc(classname, methodname);
	var parse_scnode, node_to_text;
	parse_scnode = { arg node, fun;
		fun.(node);
		node.children.do { arg child; parse_scnode.(child, fun) };
	};
	node_to_text = { arg node;
		var text = ( node.text ?? { "" } ) ++ ( node.children ?? { [] } ).collect(node_to_text).join("");
		text;
	};
	parse_scnode.(cmethod, { arg node;
		node.id.asCompileString.debug("node id");
		if(node.id == \ARGUMENT) {
			str = str ++ "---@param: %s\n".format(node_to_text.(node))
		}
	});
	str;
};
~gen_method_doc.("SCDoc", "*getMethodDoc")
)

~gen_method_doc.("SinOsc", "*ar")

// add arg names

(
~gen_method_doc = { arg classname, methodname;
	var str = "";
	var cmethod = SCDoc.getMethodDoc(classname, methodname);
	var parse_scnode, node_to_text;
	var arg_names, arg_count = 0;

	cmethod.debug("cmethod");
	arg_names = classname.asSymbol.asClass.class.findMethod(methodname[1..].asSymbol).argNames[1..];
	arg_names.debug("arg names");

	parse_scnode = { arg node, fun;
		fun.(node);
		node.children.do { arg child; parse_scnode.(child, fun) };
	};
	node_to_text = { arg node;
		var text = ( node.text ?? { "" } ) ++ ( node.children ?? { [] } ).collect(node_to_text).join("");
		text;
	};

	parse_scnode.(cmethod, { arg node;
		node.id.asCompileString.debug("node id");
		if(node.id == \ARGUMENT) {
			str = str ++ "---@param: % string %\n".format(arg_names[arg_count], node_to_text.(node));
			arg_count = arg_count + 1;
		}
	});
	str;
};
~gen_method_doc.("SinOsc", "*ar");
)
~gen_method_doc.("SCDoc", "*getMethodDoc")
"SCDoc".asSymbol.asClass.class.findMethod("*getMethodDoc"[1..].asSymbol).argNames

// add arg names without using introspection

(
~gen_method_doc = { arg classname, methodname;
	var str = "";
	var cmethod = SCDoc.getMethodDoc(classname, methodname);
	var parse_scnode, node_to_text;

	//cmethod.debug("cmethod");

	parse_scnode = { arg node, fun;
		fun.(node);
		node.children.do { arg child; parse_scnode.(child, fun) };
	};
	node_to_text = { arg node, first=false;
		var text;
		if(first == true) {
			text = ( node.children ?? { [] } ).collect(node_to_text).join("");
		} {
			text = ( node.text ?? { "" } ) ++ ( node.children ?? { [] } ).collect(node_to_text).join("");
		};
		text;
	};

	parse_scnode.(cmethod, { arg node;
		if(node.id == \ARGUMENT) {
			str = str ++ "---@param % string %\n".format(node.text, node_to_text.(node, true));
		}
	});
	str;
};
~gen_method_doc.("SinOsc", "*ar");
)
~gen_method_doc.("SCDoc", "*getMethodDoc")
"SCDoc".asSymbol.asClass.class.findMethod("*getMethodDoc"[1..].asSymbol).argNames


~gen_method_doc.("SinOsc", "*ar").editorInsert;
(
---@param freq string Frequency in Hertz. Sampled at audio-rate.
---@param phase string Phase in radians. Sampled at audio-rate.phase values should be within the range +-8pi. If your phase values are larger then simply use .mod(2pi) to wrap them.
---@param mul string Output will be multiplied by this value.
---@param add string This value will be added to the output.

);

SinOsc.class.methods.do { arg meth; meth.name.asCompileString.debug("name"); }

SinOsc.class.findMethod(\ar).help
Method

// add class and method name and check nil

(
~gen_method_doc = { arg classname, methodname;
	var str = "";
	var cmethod = SCDoc.getMethodDoc(classname, methodname);
	var parse_scnode, node_to_text;

	//cmethod.debug("cmethod");

	parse_scnode = { arg node, fun;
		if(node.notNil) {
			fun.(node);
			if(node.children.notNil) {
				node.children.do { arg child; parse_scnode.(child, fun) };
			};
		};
	};
	node_to_text = { arg node, first=false;
		var text = "";
		if(node.notNil) {
			if(first == true) {
				text = ( node.children ?? { [] } ).collect(node_to_text).join("");
			} {
				text = ( node.text ?? { "" } ) ++ ( node.children ?? { [] } ).collect(node_to_text).join("");
			};
		};
		text;
	};

	str = str ++ "\n% %\n".format(classname, methodname);
	parse_scnode.(cmethod, { arg node;
		if(node.id == \ARGUMENT) {
			str = str ++ "---@param % string %\n".format(node.text, node_to_text.(node, true));
		}
	});
	str;
};
~gen_method_doc.("SinOsc", "*ar");
)

(
// print all
Class.allClasses[..4].do { arg class, idx;
	class.class.methods.do { arg method, idx;
		~gen_method_doc.(class.name.asString, "*" ++ method.name.asString).postln;
	};
};
)
