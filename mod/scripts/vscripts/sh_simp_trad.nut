untyped
global function SimpTrad_Init
global function ST_ToTraditional
global function ST_ToSimplified

const string FILE = "simp_trad_map.json"
const string URL = "https://huizhiyin.cn/ttf2/simp-trad-map.json"

table traditionalMap // 简体->繁体
table simplifiedMap // 繁体->简体

void function SimpTrad_Init()
{
	if ( !NSDoesFileExist( FILE ) )
		thread FetchSimpTradMap()
	NSLoadJSONFile( FILE, OnConfigLoaded )
}

void function OnConfigLoaded( table json )
{
	traditionalMap.clear()
	simplifiedMap.clear()
	foreach ( key, value in json )
	{
		traditionalMap[ key ] <- value
		simplifiedMap[ value ] <- key
	}
	SimpTrad_Save()
}

void function FetchSimpTradMap()
{
	WaitFrame()

	if ( !NSIsHttpEnabled() )
		return

	table< string, array<string> > params
	NSHttpGet(
		URL,
		params,
		void function( HttpRequestResponse response ) : ()
		{
			if ( response.statusCode != 200 )
				return

			string body = response.body
			table json = DecodeJSON( body )

			traditionalMap.clear()
			simplifiedMap.clear()
			foreach ( key, value in json )
			{
				traditionalMap[ key ] <- value
				simplifiedMap[ value ] <- key
			}

			SimpTrad_Save()
		}
	)
}

void function SimpTrad_Save()
{
	NSSaveJSONFile( FILE, traditionalMap )
}

// 将简体转换为繁体
string function ST_ToTraditional( str )
{
	foreach ( simp, trad in traditionalMap )
	{
		local pos = str.find( simp )
		while ( pos != null )
		{
			str = str.slice( 0, pos ) + trad + str.slice( pos + simp.len() )
			pos = str.find( simp, pos + trad.len() )
		}
	}
	return expect string( str )
}

// 将繁体转换为简体
string function ST_ToSimplified( str )
{
	foreach ( trad, simp in simplifiedMap )
	{
		local pos = str.find( trad )
		while ( pos != null )
		{
			str = str.slice( 0, pos ) + simp + str.slice( pos + trad.len() )
			pos = str.find( trad, pos + simp.len() )
		}
	}
	return expect string( str )
}
