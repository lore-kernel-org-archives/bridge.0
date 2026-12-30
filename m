Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798592916;
	b=SBwkf9PaF3N8KZyqLGgkW+QcVcKWPSxcDxprsKiu7ZZjuQh28h1yIS82e9GxoOMpaVH6
	 B5QyHO8YROJR3hW4vOqaJ0iS/nvZsqgGi1GlpTPY3+7iyy8lcARK9K0bJUWqWFuTFr5qG
	 xtiQNTCbY+y5yKYRuA++j0EBsHfyjmh3R2VVZFWWtkmIqBKBhprFOtGUu08Uk3Pwj1YnI
	 2AbHRW7RFWQpNYdFkbtWLn6nSwLG1LJwuonF3YbxGizk+QWo9IIdxShp+rtVMLBRmvwCY
	 cMlWQyl5WPkK//AkeGHiRB9aXLEis4QI6mfOO2hbiimOFSpm7tsd+iLtpKLonyo+4PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592916;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=O4DjbkZJXLx+szjlGreVirqmDe3MH0T5jZBDH1Y+XL8=;
	b=MRbbuWjZT64vGApO2FDytbFYQne3aDuUiqiyCqOEI3LdkByczoDNB0PASkO1jw4xD8+p
	 L9bN/ifgzRCFkoGLFBEW3BFXqJuTvQX4+qEtrZ0Gdmyl2dcK+vTzCMeHMXV01dDzdg8ef
	 VxQYI/eBedgyrprqp4xBSttHUBClbpUJ45ZQjPwgcjr6ajhnbWoroqIUgoKpg36nbJLmX
	 tHFPhsyBWClofa9w83ATt6gXY6WUJJpQm+E3A4XKghyoXGvMCX3jmGy6w1diCb0VPpeWN
	 mHoLSQmNQOXW6E1ZdYDbZI44oqpujqo1l0VGfF5aeC1fAIaz1nmLE0il2b0f6ywle+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.co.jp;
	spf=pass smtp.mailfrom=hotmail.co.jp;
	dkim=pass header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b=iQa2EHSe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.1
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010001.outbound.protection.outlook.com [52.103.43.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF0E606A335
	for <bridge@lists.linux.dev>; Wed, 30 Dec 2026 01:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF0E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b=iQa2EHSe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YwvlmtPzMvUjzxxKNNdwPYk5sjBYSSXMmco/wtHZDV9/ZwG1sexVEWJrnDo/Dtkl1w8yBizl/ZdanaCMpkI7lycivgIfhmeg5uOqXLBp+tXyNMmK4xyKJvNwx3rJFLVTQuskrSNk6uVUTfH7cwnvyzOSqj3GKb5C9lm6cM6XQH7eXKT6p+biZxTLiE01wgwbooyV8BHX2XighFHC/tw5/jFNd/cW4K5vIhwUfGy6etzL1ZzmKtvfQWTlTYh+dLl/QRM0QX2x/7NLZT9tuL1eYXDEunjEsqWT6MLQ7pPxjn3+IEXfPEaCDJFLIzja7X1p4QYmAOxpLxqngEWkmTYP3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O4DjbkZJXLx+szjlGreVirqmDe3MH0T5jZBDH1Y+XL8=;
 b=zETOtkJFHR2YWyr4lFX7wzRYePWxUmbwdX/0LAPeH7W5WepJ8lXU2/llG+jUHAxJkzK6gG/3K6Rahf5H9q2RCMZyVqpiBu52nlcNuynSmF52TXkzyC/PSe00rDj9hGmryidimqso1kavzT7dfYNpIS1mE/bXoOJLhW+XBjpMeHXtcyUZ01s+p0dqhCpzT/QJ17S7nOjUBowkplPJLdd4E4p+fzL+KgHWPp2XtctDAHoZ1koHti0MkHK+G46SVEPJo6LT96MD6NbqQQle9SfohzccnhkNfJgh5+KDClO8r5ccP7ZVI/009s7BsmdmfczdHBQANJCMJVKRGmVFuy3g3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.CO.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O4DjbkZJXLx+szjlGreVirqmDe3MH0T5jZBDH1Y+XL8=;
 b=iQa2EHSecMP7Ib8h0TzTqs5+wxgSgw/EC6bx9fMCWZJLPtn8x2vvQeA0Axnd3hSrUGC79fgL+oXhbShyZbC3ss4AE4MIQ9EQe/S8HDa8zrtLY60g5T1gfcaVUApPGurBvZzxbV8rmCYSAhyv3itpmKwUPBrALDzrIBhUtzRPUfVcZ7mEUeZK5rFSAWfUOt359fYVf5nhDn6jBa01mKpmHQ3kBmihUbxKY5GNPT16lTeuzYOxlAqPosM9l6ChdKTPu4dHhbMCnKqgFp8hxw7r01JnseKtwo5xtU/7Kdh/9sTj6RcysTyMeRySXIQnjnT+9qB2w5zT4KUASMvoH/6piw==
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 (2603:1096:405:1b1::10) by OS9PR01MB12181.jpnprd01.prod.outlook.com
 (2603:1096:604:2e3::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 01:08:30 +0000
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf]) by TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 01:08:30 +0000
From: YAMAUCHI Hiroya <Hiroya@hotmail.co.jp>
To: Andrew Lunn <andrew@lunn.ch>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "jiri@resnulli.us"
	<jiri@resnulli.us>, "ivecera@redhat.com" <ivecera@redhat.com>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "willemb@google.com"
	<willemb@google.com>, "horms@kernel.org" <horms@kernel.org>,
	"razor@blackwall.org" <razor@blackwall.org>, "idosch@nvidia.com"
	<idosch@nvidia.com>, "olteanv@gmail.com" <olteanv@gmail.com>,
	"dsahern@kernel.org" <dsahern@kernel.org>, "shuah@kernel.org"
	<shuah@kernel.org>, "bridge@lists.linux.dev" <bridge@lists.linux.dev>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [RFC net-next 0/3] net: bridge: propagate port FDB flushes to DSA
Thread-Topic: [RFC net-next 0/3] net: bridge: propagate port FDB flushes to
 DSA
Thread-Index: AQHdlfzu0Kgbk4hjiEyFgAN2gBbqfbd0QquAgAAJc1qAACC9gIAAWzLC
Date: Wed, 30 Dec 2026 01:08:30 +0000
Message-ID:
 <TYRPR01MB129010989668376813E33AF059220A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
References:
 <TYRPR01MB12901B5719343C7DDF3A78AFD9223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
 <8de22951-0430-42c2-a019-bb07a6498d5a@lunn.ch>
 <TYRPR01MB12901F905B94686749D16C14F9221A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
 <ba5b72b6-2df1-4c7d-90db-1b88eab5d1ad@lunn.ch>
In-Reply-To: <ba5b72b6-2df1-4c7d-90db-1b88eab5d1ad@lunn.ch>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYRPR01MB12901:EE_|OS9PR01MB12181:EE_
x-ms-office365-filtering-correlation-id: 0413b015-be74-46b8-ace8-08df66116ada
x-ms-exchange-slblob-mailprops:
 bHQ38DpbEWCyI6jAQxstdxgywVhfORYInfSphwDQ2pOH2tSFFxlmBXgUyK3pD3kIY4muMgPFpvuHhZVf/mFJpT7qanhY3TPKRbBuAZBEhq/+ykps0GWMfGvBzfFUIRiTJB1rbr3oTW4V3CeCABPdYS+0u9obVoiwgZX6N5aBA4yRwwIRzpWprgHPryfdgxutb4DARY7DZmrX9zVuz60OD38NALnTZnCnk4TrpJ4Lh9zZslxmf8JyK0WWNs2Y1F4tY+MCcu/8i1wxgY5kh1d8YeRs8rKsSLzk/iAY5h7ImbTBHDezGZfz4Fs7iMYGcOM5eaALK2UhWPR5uyB1TzxsTSvBOr9gn4iWhmtMmnaXR8VNqRs79hlunZQLybv75P+WX6ff4ZpgSzop+okfHIB/K56W1vBY66lVJUZreEopuTCTu0exIwWF5mB1Aqu7KryWi8jz752Lt7HoO7QSCQ4JMdHyZmImR7HIzpQf9Wxfu71vNTsLncFnZnm7XxfLqgJgn+i2/JYz9VWNJpOSJ+ue1NDE2OGUIEo2kwW4PRtU/c0zV1keIV82b6LwhMBpD9smpUOXK4+VoAfZ6hATMLentQCKArTa0moeLmfSEo4DG1AOa5tlSZ01gJbnN88cKHOAocFjOHpYB2FMOPla9T84Bj0WAyPIx9lLKy15OE4PCYs338tYpv9Sew==
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|22091999003|15030799006|24021099003|15080799012|8062599012|5040399003|31061999003|19110799012|8060799015|51005399006|261223233016899003|40105399003|26121999007|3430499035|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?iso-2022-jp?B?NGhYUnVpcWwzN0FqenZXbm9WZXNBNE8vNkcxeFhTUll1N0VlRUtUZnBr?=
 =?iso-2022-jp?B?TURmV0VLZ01ocmVCMUtnMGt3S1hKQzdaenlwcVRsNk44N1FYZXpiMWJm?=
 =?iso-2022-jp?B?a1lTUUk5aDBVdGgvdUFFMkxiNHpleGhjRnUvTTBwdlBSRjlPTHdIYUNt?=
 =?iso-2022-jp?B?VlJ1ZFFEdVk2TFZIdEluSzVueVE4VmFUemdiYVFKMkErbzFHS3U2Vlhq?=
 =?iso-2022-jp?B?UVBxZjd1WlNEREd6bjFsLzdUbWlEZVZGcVJINFkzN3prK3dpZUlWdDZU?=
 =?iso-2022-jp?B?em85VXJSR0VOa0lOemtYY0NUOExmU1dVaWtWWW96MjhWOExNYTVkcFlu?=
 =?iso-2022-jp?B?d3NneWQ4U1MxUUdFbWVxcGtKVlFmSlJ0UmNRN1hrY2hKK1oyNldiVnRk?=
 =?iso-2022-jp?B?RXBkZ0JGRVBmMkFXMjJRejBXNk1BaWhsRlE3Ri9oMmRhVncvdEx1b3Yw?=
 =?iso-2022-jp?B?MGFRNkdPajU3MjBZdUs0aGoraEp4NlpSLzBzZmZ6ZDZjNWtUb1dJcDcz?=
 =?iso-2022-jp?B?WDlxTStNd1VsbHQwNTRQSC9xNTRRMW9iT1lmUmVWdDlESS9QaVVzVFl6?=
 =?iso-2022-jp?B?M2x2WW5KTlVxWXdjazZnWWVFWWRCMm8zQ3JUSDRycW9BM0J1TWlUOVN4?=
 =?iso-2022-jp?B?aWxVM2N3S3A5aGdTZkdmRW5zV0tjY3RDWURXUmdpK05Ra0c2dThuRGpi?=
 =?iso-2022-jp?B?R004Y3JMZ3RKbjhreUd1alh0cFVjdFJ5eHYyeTE5N3dHTjY4L3JacUt6?=
 =?iso-2022-jp?B?UGRCREllcmZscU5CSkNHTE5sL1lWRnF4L1BwcUFUTmlLQXFBcHErdGlG?=
 =?iso-2022-jp?B?UXMwaHkwZ0V0L1M4c1A0V3A3RFN2a2VwK3k0dzRjTE8rUUhYbEtSWnJw?=
 =?iso-2022-jp?B?SXdzM3ZIbFA0bFlzYU5QYjF5bC9VdmwzK0NaVDRUYXpTRi9MNTZsMG5R?=
 =?iso-2022-jp?B?TnFiRTRFa2pZeFY1bEtzWEJaWFNqL0szbWpNeFBqVldtQk0wRXUwT1Bv?=
 =?iso-2022-jp?B?ZDZrbDhNVW96S1JiNnVxdHd5SXRJZEVjbGpwUDFzdy91RS9lRlBCV1BY?=
 =?iso-2022-jp?B?SGNZc3hhY1dxMzRDM1RiYVZRaGVOVE1TZC82RGgwL2sxYzRtV0VaVnMy?=
 =?iso-2022-jp?B?VU56WU1QYnFRVWlGWFQreVowUUVnKzFiNWlvY1o2bk5RUHJvOFg4N1R4?=
 =?iso-2022-jp?B?RmdNaXFiUitwMVFEWE95RDlRdnBRcnErU2d5LzEvcjBCZEdvTzgrY2Nm?=
 =?iso-2022-jp?B?VEozNm9Cc2VKNUN5dHgxR3B6RE5qZ3NqbEloMnlic3R0WmcweXc4c3FW?=
 =?iso-2022-jp?B?QXM0VFROTTUwZFdIYWNPdjMvZG5IQlRZSnE2UkZLcEVDTUhndVZ1UFB5?=
 =?iso-2022-jp?B?K0NGRmJxeFljSTROR0NSMC9nVjNaZnR0YU96bEpzbjZVTkNTY3pUaXhs?=
 =?iso-2022-jp?B?NTJEZCt1U0hSa3dXL0d2d1Y5U1BrWWc1M2JvNDJuZWoxTXJhN1UyTDkv?=
 =?iso-2022-jp?B?blZiWW9DQ2lJendqUEtaMnZXUk1wQjlCQjhvTUZKK1NwQ0R6RHJNOEdL?=
 =?iso-2022-jp?B?am9nQUR1dlIrL0d3WDJTb2l3PT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?NWwzM3J1cHhyUTlkcWFzTDRrUUpuTFRzczdIV25VY0V2TU9xbXc5U1Vm?=
 =?iso-2022-jp?B?YkpJcmRubFhhc2N6K2Y4ZEdzRGdtMWtndGFXNkM0WEVvbzA5M3JXY1c3?=
 =?iso-2022-jp?B?NlduNGE2S2c3T1JaaDBuTm9XdmVmMVVuYnQrK25NMUh6V3hyYlQ5S0JR?=
 =?iso-2022-jp?B?T1FlSnFJMkswenN1RmJ0R3U5b1ZuSzlBNHlEekh1VGNFZVR6SjhNQlZP?=
 =?iso-2022-jp?B?ZVNwNi92LzdUUzc4d3cyQ2d2MGl6THFKaFhWVHlYekYzdGhtL1oyaXh1?=
 =?iso-2022-jp?B?ZXpGWmpzaTRsaVdzMHl3ZXhldDNWTy9iSTZIa3JRTmVRTjNvdk9NcE1u?=
 =?iso-2022-jp?B?eHBnOFdXVGhPNnV3V3RtNFJmdVFLSkNCcThZM1M5bTNGTnBVV0VrWWJJ?=
 =?iso-2022-jp?B?RVczbGZNV3cweitxOURMVkRTOGQrbGwzSFFIRVZyVW9yVjNxNGNxN2NI?=
 =?iso-2022-jp?B?RmdwKzZwM0dha2UwZEZmZ0Z6TVRoRERLbXFVWVZwc0YxOU0yT2dDUVlw?=
 =?iso-2022-jp?B?WmFnenlpRDlRQnJtYjF3STAvdVBjdUVLQWRGZk1HdUFLQjV2NXdLcHQv?=
 =?iso-2022-jp?B?Y21RK1BzMzk5eDV2NHdjWlp5RmNZbS9vcU9QdW01UjJwVU9hb05qSEtq?=
 =?iso-2022-jp?B?SGhLZHNDSlhTMVZKaUd2RWlSMlRCZHhla2wzL1E1L0pWMG9lWjY1bjNx?=
 =?iso-2022-jp?B?VFg3S3ZQZlZEaEhOaGpmeXdXUlZoV3pRUGVvV05pck9YRGY0NlVNbXFB?=
 =?iso-2022-jp?B?TUhzeU0zOHBFMlBHdWhZaXgyWmdwQVlBR2l6ZDFLNXdrZmk4eCtrZVBR?=
 =?iso-2022-jp?B?cG50RE4rZXNvdStmbHN2K2p0SnZBdUJsZ0ZWeURlSGZHa2s1WU1PYVdh?=
 =?iso-2022-jp?B?NzZsdzFjTVQ5V1FKRnlITGVzYndrV1JUekU1V1orQU9xMyt3a1R0R09E?=
 =?iso-2022-jp?B?eGpZbU92VWozb01sWkpTK2NDLzdsOGJFaTBsRUllVXcxZSt6dENOT3R2?=
 =?iso-2022-jp?B?TTFGQ0NVcWdOMFgvNUJSU3NrUkJCRU5RbW1LSXYvSHduV2hpSFBOTi9o?=
 =?iso-2022-jp?B?TndGc3Rlb1RRemFTTGlsM3RsUlNlZTRKL0pDanpTeXdyTGJKM1JMazNL?=
 =?iso-2022-jp?B?ZGJ1MkRpbjI0YlIwbEJONG5UaVU0eUtFVDllMHBzdlRwa3VMQytXaGpz?=
 =?iso-2022-jp?B?STdzSlpvMlZxcEo0NDlUSzExSWlIRUFqMEtJN3JLWnljK0xPY1FuOWJQ?=
 =?iso-2022-jp?B?ekU5M3dMY29SVFFMczE3a0pkNnc2TVIrZWdhR2x3Y25YVTlqMDY1bnU0?=
 =?iso-2022-jp?B?R1BtYUtjL0k2QnhSMzJ1L1FnaGVwbWx3MFExempQMllnWTZmU3RKeHEz?=
 =?iso-2022-jp?B?OFc4aDE2WmN4dzUxdXZZd0kwemJxdFVvY1BZM3JocCsvNjBzQS92Vk1P?=
 =?iso-2022-jp?B?YmQvMitWSlR4ZDlsTW9IY2RMUkFXb3FSZW9zeWN0RXpBMDkzd0lodjlt?=
 =?iso-2022-jp?B?SUJvYytrWU92ZzAvRUdtMjlFbUlDWWIvV1JlUUI1YjI1ZGxzNExwMVo0?=
 =?iso-2022-jp?B?VEUzWml2TUNXajRQQ2hGekN0ZWJ0SXpDL1NXck44TXhZM2F6RVg3dFNi?=
 =?iso-2022-jp?B?MVNIYk1Dc1lmQSswaE5pbTBzVDhkZGt3OXRBTEtuYlRqbnFpUGNZRUFS?=
 =?iso-2022-jp?B?ZEQ4M25FM280TjdWQkRUNm9WbG9XeVo0aURkNUtGNUhvYkhaZWxaTEM4?=
 =?iso-2022-jp?B?VFhJekQvYWllZmxWUGM2cTM3dS9pTkFCelVaTGZFODFEcXVOck1URG1P?=
 =?iso-2022-jp?B?enB2T3Z5QVNxTWNZbHl3aW9iVjFha1VWbzZYY2pBQzNPdU85VmVPbHBW?=
 =?iso-2022-jp?B?OUtxY2RBdktZckE4WUVtWE83V0thU1N5ajJxc0laNVBPc3g1KzM0b1RX?=
 =?iso-2022-jp?B?NGQyZWRJczJmWVNTWS9kTEhEMVVqeVU3RzkwRFpHVGN1Tlh5a3E0RlpF?=
 =?iso-2022-jp?B?az0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYRPR01MB12901.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 0413b015-be74-46b8-ace8-08df66116ada
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 01:08:30.2231
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB12181

Hi Andrew,=0A=
=0A=
> The symptoms are useful, but they are secondary.=0A=
=0A=
Thanks for the helpful advice. That makes sense.=0A=
=0A=
When I submit the formal patch series to net-next, I'll revise the=0A=
commit messages and cover letter to explain the missing offload of=0A=
brport/flush and IFLA_BRPORT_FLUSH first, followed by the RSTP example=0A=
to illustrate its impact.=0A=
=0A=
Best regards,=0A=
Hiroya=
