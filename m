Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374446;
	b=p86RXtpVleB/uaqACgazbSszJNHCQJ6DFPbIHGDCzTAaeuPKojJt+zQbA3poJHWdTTlK
	 ihFMWSK03azil6x5LZwzvsgy6ZuLhc8bjxC28FzlUCsKQ4NtUwpyXihGv9Qwhpf0oqfPn
	 NDjiK9pGgL4bPRmCilcPVqSHvZHfCyjAedmc2fWVoUgQoB0VakkUmyIqU0Hokmku5cyhM
	 +s1ILiKYcAK8o7STQdvNvpKqhB1SvelcuoHOva8c4jBEsnLxZkRZM07jNgMN9XbryiJP4
	 MTx2xHQkxXlb9onqfUoL9oxHxVxf0NrEWNj/gA1VUlLzw1Ee3Y2X0ALdbKnsROPPwiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374446;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=jGb/4ZBr60Vy1C4MZBAJNQxVVGGmiUJOuSzThXXCQ/A=;
	b=Yg/NWf2rlvXjY8GIlPrNuGuxeNsrDBn6rQ+bHmSmUVSwvmF4Uvw09eCLuWyIetM2eNAG
	 LPLdC474ppx+YPEaeMzJc82X7XvQBd2cl+aFn4/ssxadpF/R4lP7YGa9iS/lRG0+YcePK
	 hOLjS4l/7EQnf22GF1uUWB4/QamWtxPIPOHeYsrwneEZEO2UNemmrmgfkJrXpXUa04UyB
	 UXbiWAEMdRKZ39fYowQBAdpbxgHfnfthO52lRftdTlEtp+qLa5i7ZX9H88S/y+YIcu5/U
	 QGO+WMnCtEW3yq72Bbo7sKllPjWGgTfSaLKWJozLzGb2qGw56NefW8u+30ITPa8oqxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.co.jp;
	spf=pass smtp.mailfrom=hotmail.co.jp;
	dkim=pass header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b=FGLqfqOm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.4
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010004.outbound.protection.outlook.com [52.103.43.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4B3606A31F
	for <bridge@lists.linux.dev>; Sun, 27 Dec 2026 12:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b=FGLqfqOm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IpQtoYQfVWmRvKLsZ4S/bGli5YdsxNPecaFsgLVvOYCG/h8JZf9gax+FpVhH+3UhYu01GRA18u04ElvfeC1BzRx2ZhV98nZCBfriXtf3n4cBNrLZuFEoaaNlDClVbSSP03pMpbN+yxOqXTUCb2zjlUgYueOEvYQ9dh6DwymhIfbUGjNMY/ngobysEcmFcLNL++KP/HIM+FmqYt63hH+aouvEMgtmHkxlDjVf8lbnFReizAWwp57HUeueIsBsMDG1ZDSK2D9V90T49PFAekPkOMVWwqJmV/za6swVzjXsdxiwcrwLm8FPxUheWJdV3/RmE1vRLbcqth1ZabUbMDU2PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jGb/4ZBr60Vy1C4MZBAJNQxVVGGmiUJOuSzThXXCQ/A=;
 b=fD6AUloi6NjHPU3IThMGMipfJH9UHWdD/GDuNjng3GKwfwzgDWvgP0k99TMeZlOXWTW5r+m89tbKMud+XODJ0XvtWlpW/b+8ROhL69TksuxJrB3aalZpX1XtRY5RpsUCspmnP7CODvrIOt77aDo7drAHJVK07BWCR5yuQ4m7bq86x2uqWRh+pceCYzi+Dt73GJHhc2U7fqgVyl2c84yGAOqUDwldQGylrGAXCvZERLJOspQyYFSD5p40tQJNmCS4ULeoHGRhTOYWEZ5AOEqIyJpb9HyMPe93i3C0Zm7aw2OjCpUR37U70HeUtC50LzH3oVGxLNVMpn/fPRwfUBWvQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.CO.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jGb/4ZBr60Vy1C4MZBAJNQxVVGGmiUJOuSzThXXCQ/A=;
 b=FGLqfqOmHDZPskfM0EA3h2l7MG+8SHN8qhY/46HgMuRWATZZTNCm4Hk1EbZpXSENFvXkWECHEKYiT4wZCdCtrSU4Z3JRZahq4WjYCqXxf3jSdkA8A2/iBalbb/ySFfSvgTGcMySYjxnUL4Su7814pbz3r5ugA4uhI4Dsk2si6Zs0y3UhTNTguEHfz15zwTnVAb/NmGY79Cre7HDybkU3K/LgKapI3eODDWCzmKHgOvfEfSNqqg1IIs86SD+P6MFvTlDVAYL0UfaWPW2guI9xpKO6NiNwRW9hN1Q5YbqQn6DM/ZiDyEG+UljmIeNrsCr15Rk30UnhJpwbg3rLJDPuMg==
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 (2603:1096:405:1b1::10) by OS7PR01MB17163.jpnprd01.prod.outlook.com
 (2603:1096:604:455::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 12:27:18 +0000
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf]) by TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf%5]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 12:27:18 +0000
From: YAMAUCHI Hiroya <hiroya@hotmail.co.jp>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "ivecera@redhat.com"
	<ivecera@redhat.com>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"willemb@google.com" <willemb@google.com>, "horms@kernel.org"
	<horms@kernel.org>, "razor@blackwall.org" <razor@blackwall.org>,
	"idosch@nvidia.com" <idosch@nvidia.com>, "andrew@lunn.ch" <andrew@lunn.ch>,
	"olteanv@gmail.com" <olteanv@gmail.com>, "dsahern@kernel.org"
	<dsahern@kernel.org>, "shuah@kernel.org" <shuah@kernel.org>,
	"bridge@lists.linux.dev" <bridge@lists.linux.dev>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: [RFC net-next 0/3] net: bridge: propagate port FDB flushes to DSA
Thread-Topic: [RFC net-next 0/3] net: bridge: propagate port FDB flushes to
 DSA
Thread-Index: AQHdlfzu0Kgbk4hjiEyFgAN2gBbqfQ==
Date: Sun, 27 Dec 2026 12:27:18 +0000
Message-ID:
 <TYRPR01MB12901B5719343C7DDF3A78AFD9223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYRPR01MB12901:EE_|OS7PR01MB17163:EE_
x-ms-office365-filtering-correlation-id: a65c592d-85f7-46b1-e1cf-08df6414bf5d
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|22091999003|41001999006|4040399003|4140399003|24021099003|15080799012|15030799006|261223233016899003|24071999003|39105399006|20031999006|7071999006|31061999003|8060799015|8062599012|19110799012|56899033|26121999007|440099028|3412199025|10035399007|102099032|40105399003|41105399003|3430499035;
x-microsoft-antispam-message-info:
 =?iso-2022-jp?B?TFBpLzFqODdPelQ5T09xSWVrMm52TUdubG1zdHJrUGp2a2l0VWgvUTdt?=
 =?iso-2022-jp?B?ejVQakZBZFJwajFVWmZXTTZ1MFVYaVlod3lSYkR3Y0tXTi9pOUdjNFUy?=
 =?iso-2022-jp?B?YzBXWUZ3bHB3SUhPTTZaMnVZeFhOUWo3SnV3ZkNUZnZuclRsdU1hSG81?=
 =?iso-2022-jp?B?TW5jRHdXU0kxcFZJTGphb29ubnVRU2RjT001L2hXRGVQTzUzaDlMWHRy?=
 =?iso-2022-jp?B?ZW5UUHliVDYrVnAyM0ZMQnZDUHgrbFU5a2owbW5xSFhjVnBoNXR5V2RS?=
 =?iso-2022-jp?B?V2IzazJhR0tyeU1ueE8wWldzM2VWWEpCM3RBbVI4bGJFRjUzOEJpL1Jk?=
 =?iso-2022-jp?B?V2hQMkE0RFJIakt3a2Y5SW1kM20waHBXWjQwcHM1VThhRWdleTRjMjQ3?=
 =?iso-2022-jp?B?RERneEw5TTJVc0xpYWJFdG9ZN0JHMzNTUFN2R3hCaWo5bjV4N29LVU16?=
 =?iso-2022-jp?B?NG8yY3NXc1piV2ZhajJoUk85eWc3cG5YTmsxL1Z4U0s4Z05aeUNOMS9J?=
 =?iso-2022-jp?B?RU1peFlER0RzZGJhMXZuZXlWbFVLb00zK2tjbmhMQ3B1NnVQN2plMkc3?=
 =?iso-2022-jp?B?WlJ5NFhaMmRZVVlIckZWa3l1QXJGWnNhb2lHVkRVNWZrMWNhQ3FudnRy?=
 =?iso-2022-jp?B?ajU3aEV3VXhnTkFsa1NVN05zU1BYUlE2RTdZNDVYVUgzOCtaWWlhNlUz?=
 =?iso-2022-jp?B?dGtmMDVsRUlmQ04zbjlHRFpoMTJjd2Q5Yjg0bndINHFxK0tjOFNNNGlR?=
 =?iso-2022-jp?B?VUh2N2l0SWNDU0ZFWFlIbmJySkQ1REJZR3c4OEdTbUNLa3lZZHREOFA1?=
 =?iso-2022-jp?B?SzJNRGk0R01kQXpkRXBJdTVIYm81SVBnQTdYSjJyaEM0Y0VhNURFTi9o?=
 =?iso-2022-jp?B?OEhOVzh6ZkcvTmFNVnpKbVJGdWRpSFRST2tIUmo2dWRmYUg5djhYU0tO?=
 =?iso-2022-jp?B?cnMxb3pSL0lZTmVUUXNlTXl4ek4yMHFiVnJRT2QxMzcyV3ZDVVdxRWEx?=
 =?iso-2022-jp?B?VkRzY2JPSU0yT0NDSkZEZ0ZSWlRoSkNyNVJuQ2ttdjV5UjJWM3JzSmw2?=
 =?iso-2022-jp?B?V09KSTdMZWFHa0sxdmh6SEVDV3RLQVliWWhKbFV2U09sR1ZFZjlacHJJ?=
 =?iso-2022-jp?B?QzJ3WEpLeXFPSC84OXdGVkZLZmxlYVFjZDF1T01WL2gxTDBEbnIwTVNU?=
 =?iso-2022-jp?B?SkpnNkpnbFEyWnJlcyt0VTh0WWF1Zjd2WDBGVU5hbjhjMkVaekdzVHFr?=
 =?iso-2022-jp?B?Z05DT1R1RjBoeFE4U1FjUzdCQ2Ria1lQZ1BCS01IbC95VU96enplT3hl?=
 =?iso-2022-jp?B?WURDTDBIL1oxUDlrblo2VldFdENBMlBVejd5c1RpSHlXbzJseWRLRGV2?=
 =?iso-2022-jp?B?dDZrelBMT05hSmQwMkdzeG44cUVMMGNQR05nckN2dURsN3NkWVROS1Bq?=
 =?iso-2022-jp?B?ZW5NS0E0UkVkWnRUUGhGemQ0TU9KNjNGL0RicXMyUDhBTHkwVnQ3dW1M?=
 =?iso-2022-jp?B?TkszbGk4TlFzZzU0T05lTXdmeXBjSW9zZDJwYnMxcHJKL2ZOWHByMTFw?=
 =?iso-2022-jp?B?UEdtN3NaNHREVHE1QTNXUzI2VlFuMEM4WjFza0NHWHk2WXY1MVdGQklN?=
 =?iso-2022-jp?B?d1M2aWRwVjFYdC9JUmkxRzVubGFLNjFUZU9vTUMxOU5KVnU2RFB6dDFH?=
 =?iso-2022-jp?B?Mmh6Y1JDMTBGYlZoY3ZGbmR3WHFEM2ZoNVcvalFLTGZEWWxoZzVzZjVk?=
 =?iso-2022-jp?B?UGQ4LzFnK0UzcjI3U09ITDBuUHc9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?R29vOEM5eU9naHloaTJRSURmYkYyWDV1aUhRMnpmcnRiNkRlL0YwOU92?=
 =?iso-2022-jp?B?QS9CQ2JPb0R3emlsQS9FVU1JY3FMRHh0QlJndy9PTjg1cXYxTzlubTNm?=
 =?iso-2022-jp?B?SXpUSVhjbTJRekhvUjQvTmZ0NHROUGFWUFBKMVBzRmliSE93QlREUlV5?=
 =?iso-2022-jp?B?NGx3enZjRWNVMU9zN0NsWU1rZU1zRWVVa3EwclU0dmtWVW83eU1lTHdt?=
 =?iso-2022-jp?B?NG5PT251eHg1RVVmNFlsaXFkQTBNZjJJMEZJSXhDRUl3aG5ZUWdzVDlG?=
 =?iso-2022-jp?B?UjBNajdXSjJHWG9jTHh5ejJ5akZqSEV4RG11SGlFMytMdTRNZ2dJL3hZ?=
 =?iso-2022-jp?B?RzAxdmhFTzI4bjhuTE0zNlRhSkhEY3F5amp3YnRWdnB4Ykw2eW1KQWRs?=
 =?iso-2022-jp?B?cWw3SjFWaGNkMStuTWtTbGZheVRwV2NPcGVzUjdHOEVuWDZkYjNDRnZW?=
 =?iso-2022-jp?B?elpMdEx3Qk4rSExtNC9vQnRMWXlsM0R3Sm1HZHUvWnVPVW11VXBnRVNt?=
 =?iso-2022-jp?B?Ym9tZWlORmhoMVVKb2VDakdRVGkrSnNPZEwrOXVIb2JXK2t6U2tJT0xH?=
 =?iso-2022-jp?B?TmEyR2dmWVdwYU5iU200M29rTHBHOUNOVzBCWGtFWWF3TllsY09jWjVU?=
 =?iso-2022-jp?B?L0FCcTN6bm1rd2ZzdlVibmlLbHVRbkdqN09BdzVWMkQ5b1dWM1NHR3Za?=
 =?iso-2022-jp?B?MkpHL1lrZUZEa2FBYU5KVjd1OWk0OGVNWG4rM28xNFpKeVBjRHlwc1hT?=
 =?iso-2022-jp?B?aG55RUUwWU15TTAybysrR2gvTHl6czZST1BldThJcTZWTmNacE9wZDk1?=
 =?iso-2022-jp?B?UzRtcFI4VGpMV2VNNHFtZk0vbkRFeGhBNE80KzAzcDVNVXhsc2thdEFp?=
 =?iso-2022-jp?B?R0FPYUVRYklzR1FSZWh5NURuOFpCSTdiVGZyOHBnUTJwTDZKUXpkR0Ru?=
 =?iso-2022-jp?B?TFVNZXJGbUdJcmczalhLaU9GRG1rQURmYi9hdnM5SVZXS0k2MG5Qc084?=
 =?iso-2022-jp?B?eUlCSUdUQWl4QzZENUkwT09VOWNYc0hTeC9nam5RQTgreUdxWk95bU1q?=
 =?iso-2022-jp?B?dk1GeEFJVmMwTm9qeWdrVGdLWWNwSW1IblEwd1hteGdpNGdTUDQ4cGJG?=
 =?iso-2022-jp?B?ZHdUUmdhWkNkMjd1ZjBaRUpYbUVuQ1d0YjFHbFBIRGRqYlJOVzIrN2F6?=
 =?iso-2022-jp?B?SWdPc1lWZmlkTkhuMDZBb0NPWHRPeU9QamhQelowTm9NaU5zR2FEZE1n?=
 =?iso-2022-jp?B?YUlpa0Z5YktXRDBWaTdMbDU1a01XNktyWXdrTzVBbUNaMTdKWEczRlFP?=
 =?iso-2022-jp?B?V2FNN3FrN2xPSDFkTVl5ZXZQcWcyZENOWmc1ZXhnejFhQ2VQOFRackZx?=
 =?iso-2022-jp?B?cUJqV3loNHlBTGxlTFFubFN5WjJiSmFzcFJpNU96MGpVaUxTTExIbXVI?=
 =?iso-2022-jp?B?Qm1hTXVqdVAxcHpwRFpLOVFXUE5xZWVrVHVwREhTOGllY3k3VFZpdnhn?=
 =?iso-2022-jp?B?UUFkQ3lTSXk1akdIU2VTSW9QZllrZUowQUlveDV0UjhwTnZCWTREV3RE?=
 =?iso-2022-jp?B?N0hUM0NaaEFjU1ZXcjljWHBBOVJRQzJyZXl4bGh6bnZ1cm1kenlZUFhK?=
 =?iso-2022-jp?B?Z3g1a1lnZmNSNmt0aGw0UzBKV29henJYTDlZRVRCbmpRWDdzTVh3K1Ba?=
 =?iso-2022-jp?B?ZTRtdVlydUorREJIaXhiVzBVWkgvYVEzSkE4VGE5bW1XWEo5ZVlsbDB2?=
 =?iso-2022-jp?B?eEpMQ29BQmlUYkI4K1pMWnIvY3hUbktIQWZORVlnMy80QW9vUGNwVHpw?=
 =?iso-2022-jp?B?RXFmM2doMGdQa3p1cFlyaG9JTlpNcXFuL1hOdWlsOVZZV0ZCSmhER3NK?=
 =?iso-2022-jp?B?SG1uRmxNVGNmRmt2VThFYTBCenB0THNlVGlESVBtelpBZ1dPSVFxZDd5?=
 =?iso-2022-jp?B?SXN0Nk8vVE50MWtRNVE2RnZsbFlpd1NJTHNXMzE5QW9nRlJTMEw4akJL?=
 =?iso-2022-jp?B?UT0=?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: a65c592d-85f7-46b1-e1cf-08df6414bf5d
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 12:27:18.1616
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB17163

Hi,=0A=
=0A=
When RSTP reports a topology change, the old port can remain in=0A=
forwarding state. If a station moves to a different port and stays=0A=
silent, ustpd can successfully flush the old bridge port while the=0A=
switch keeps forwarding frames for that station only to the old port.=0A=
=0A=
This series passes explicit port flushes from brport/flush and=0A=
IFLA_BRPORT_FLUSH to switchdev. DSA calls the driver's existing=0A=
port_fast_age() on each port offloading the bridge port. The bridge=0A=
still cleans up its software FDB. No UAPI changes are needed.=0A=
=0A=
I would welcome feedback on the design of the flush request.=0A=
=0A=
  - Is a synchronous switchdev port attribute a good fit for a=0A=
    one-shot flush?=0A=
  - Is best-effort hardware flushing sufficient here? The callback=0A=
    returns void, and retrying could remove newly learned entries.=0A=
=0A=
Hardware tests=0A=
--------------=0A=
=0A=
I tested both kernels on two NETGEAR switches using the same=0A=
out-of-tree Realtek drivers ported from OpenWrt on each board.=0A=
A test build of OpenWrt's ustpd received RSTP topology change=0A=
notifications and wrote to brport/flush. Both ports stayed in=0A=
forwarding state. A third port supplied a frame every 10 ms.=0A=
=0A=
Each switch ran six trials per kernel, alternating directions.=0A=
The destination stayed silent for eight seconds after each=0A=
notification. The flush write succeeded in every trial.=0A=
=0A=
                       GS316EP (RTL8382)    GS750E (RTL8393)=0A=
Old entry gone, base          0/6                0/6=0A=
Old entry gone, patched       6/6                6/6=0A=
New port RX, base             0/4800             0/4800=0A=
New port RX, patched       4794/4800          4794/4800=0A=
Median first RX, patched    10.210 ms          10.278 ms=0A=
=0A=
The switch FDB showed that a control entry on another port survived=0A=
every flush. With the series, unknown unicast flooding delivered=0A=
frames to both ports until the destination transmitted again.=0A=
After relearning, only the new port received the traffic.=0A=
=0A=
First RX is measured from transmission of the topology change BPDU=0A=
to the first frame seen on the new port. The test does not measure=0A=
link failure detection or full RSTP convergence.=0A=
=0A=
In arm64 QEMU, an instrumented dsa_loop driver verified dispatch=0A=
through both interfaces, including both members of a two-port bond.=0A=
All 11 checks in the extended bridge_vlan_unaware.sh passed on veth=0A=
with and without the series. The hardware tests used sysfs and=0A=
standalone bridge ports.=0A=
=0A=
I asked OpenAI Codex to investigate the OpenWrt failure [1], port=0A=
the changes to net-next, compare hardware forwarding before and=0A=
after the changes, and prepare this RFC. It generated code, tests=0A=
and draft text and ran the builds, QEMU and hardware tests.=0A=
=0A=
[1] https://github.com/openwrt/openwrt/pull/27759=0A=
=0A=
Hiroya YAMAUCHI (3):=0A=
  net: bridge: notify switchdev of explicit port FDB flushes=0A=
  net: dsa: fast age ports on explicit bridge FDB flushes=0A=
  selftests: forwarding: exercise explicit bridge port FDB flushes=0A=
=0A=
 include/net/switchdev.h                       |  1 +=0A=
 net/bridge/br_fdb.c                           | 17 +++++++++=0A=
 net/bridge/br_netlink.c                       |  7 +++-=0A=
 net/bridge/br_private.h                       |  1 +=0A=
 net/bridge/br_sysfs_if.c                      |  4 +-=0A=
 net/dsa/user.c                                |  8 ++++=0A=
 .../net/forwarding/bridge_vlan_unaware.sh     | 37 ++++++++++++++++++-=0A=
 7 files changed, 69 insertions(+), 6 deletions(-)=0A=
=0A=
=0A=
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e=0A=
