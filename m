Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374916;
	b=JI2AHUvYuRIQJozR1o3DdkskCJ9x7/+TOZsjLOpQ+ugjWicC1vvAyheHxzdj4r/Hy/C6
	 7li9FHSiyJaK8WcsXJH+MrR1+XjlZmMUte8ZmS4/x3ADaH5tSWDH+fVD5b6QK86fV2nex
	 vTUlRSgDXVsEOXHa+AOAsBr6UEx7Bdw0G+7mAJnidSCVyDm14J4RoNsQYZX+N76h7PHoi
	 tfPWYG01NzWbTG0VbI1qjWS4KccdhHea9KYwcCMSC62S+8XiPHdkspvCCKfcZ5Jz3sJ34
	 pNYxYMa585t7uD69BnFYCaCxCCvLC3tNzfaDIc0EGSAdtdX2w6qAYnM5twXdCn1MObg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374916;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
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
	bh=Y5AgfTpDBP9oQHt6P/7slA+uEW26DymtOq3T76gnMCc=;
	b=RTXMA1eTlD8nP3D1nU9xu5azS9f/WvWy4kQpm0NEpZ5jCeHoWq1TsYa+rXP3NqlfOvMS
	 yProIG4YIjvqMZnGleJ2On2Jl1CQWQ2xD289BTtGi3QEyKX6UPJpa6U89VRSkPAaKXwQ1
	 HmLHmC+EcXfVtCkHqwbHDcnbagcYxHvOzeFkYOHBPQlWBO/thbtUn9G/Pt9VS7dRtZC0y
	 KQ+I/tjtxJbh+XL7tGsyxaqIdcP0laM/UMJrJ63UynLHBMboevE3Lll1t/26hSG3yvusS
	 T2TLOEhcyBqeg5TnN3cGZ2Pomv6mlSRrco9cSXgbnuEcAVoVh1vcXjg3dzmzJtTfSXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.co.jp;
	spf=pass smtp.mailfrom=hotmail.co.jp;
	dkim=pass header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b="a/bIeGkd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.19
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010019.outbound.protection.outlook.com [52.103.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85716606A324
	for <bridge@lists.linux.dev>; Sun, 27 Dec 2026 12:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85716606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b=a/bIeGkd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l1ETM+KBtkLfZcL2IAMAJcBcOZdKLcDW6hfVl0SLD9CS/d438pejua8kf6uz4OWn0FeJw0UTi/8jOSpCyj/C57x4e6JrbzqhkPerLw4lHpT+5jRBzD+t/C51m0T4vC5qY98Xb4UmSgcOKASV6DXzJUwsNWA15R9dmzRsgdgJIzSoQ/xTZEUK2JBS2Nx/vfSL30XmvMZ0Q3rZAPtL6QukfRMurcrIFYIV5ZFe/0YX+u3NhOASFn2RA8bVoGQYd+o8syhFzv7sBDEAW194R7a01Wr+KBt06CFmxRO9xlGjupDln0dV2ufN835aV2hmVxHxGToEyLLV8lxPL4+vgfiinA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y5AgfTpDBP9oQHt6P/7slA+uEW26DymtOq3T76gnMCc=;
 b=kpHuasks37TW2ZZxiKJnvYbz98Wrv1+5LYS07Y9+B8+1oMqc1mdvniNLcWoD6ISZGycAtJUvoc+K8qyEvX5s8MFfgo7lfv4ULtZSEFuWoRXy+L+Vtlx3lKUggQ8/ePZ9C0MSStd+9rVtPvyOcSgK6p6kstoU2AB7tIL79nlz1IBYeD3MIO/8GWz1KszpvNOIpSBProfNNDbwYo87AafU1U30foPEchTjp8xTEJGRGaEDx0LKUAXIkiIgfVIxXJ+/ZA6ltLjTgmDjiOTdiMxMMYBuVI0+UKvzDYiT763taXsrIzJEpm/V5oyTPZffmT6oddH4lhkgTb8cZ+F51boT2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.CO.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y5AgfTpDBP9oQHt6P/7slA+uEW26DymtOq3T76gnMCc=;
 b=a/bIeGkdV9EBc7I1LGkBCsNgixdp09O4TaUlOtiD7nREkxJx+DC8GpDAcAnJHjW4XoyIlq0IQUEljTnBZa2Kn9QRFciYkoTWKWxLsCOtTj9/z8MarSP0RAvpPSpxqY7VsYy4pu+ateYO2voFQLdELgsrXz42xMWRgXKdxkObZRHj8OE1Z5K6rOtVJVxGz2YdJFpmvnC4sXyWituGbDlkJdBGJQsSvlwF0uOh0CWJ+XVa8W6crQnKI8NUht16JzZXDLMYk1hWy5JxIDIu15nO0sGhOIgrzEawj2OhSNTLGNXh5b8nhyuuQUTGEMYX1WPJc2jRjvmzycVeG27UiNpeuQ==
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 (2603:1096:405:1b1::10) by TY3PR01MB11562.jpnprd01.prod.outlook.com
 (2603:1096:400:377::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 12:35:08 +0000
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf]) by TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf%5]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 12:35:08 +0000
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
Subject: [RFC net-next 1/3] net: bridge: notify switchdev of explicit port FDB
 flushes
Thread-Topic: [RFC net-next 1/3] net: bridge: notify switchdev of explicit
 port FDB flushes
Thread-Index: AQHdlf608Jn7oCOt2Ue0ZL2lSodd8w==
Date: Sun, 27 Dec 2026 12:35:08 +0000
Message-ID:
 <TYRPR01MB12901A27BCBA7476BC5F63F199223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
References:
 <TYRPR01MB12901B5719343C7DDF3A78AFD9223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
In-Reply-To:
 <TYRPR01MB12901B5719343C7DDF3A78AFD9223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYRPR01MB12901:EE_|TY3PR01MB11562:EE_
x-ms-office365-filtering-correlation-id: da710b1b-e02f-4daf-57e6-08df6415d76d
x-microsoft-antispam:
 BCL:0;ARA:14566002|4040399003|15080799012|19110799012|51005399006|24021099003|15030799006|41001999006|8062599012|8060799015|31061999003|261223233016899003|12121999013|24121999003|22091999003|40105399003|30101999006|261005200801699003|3430499035|11120399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-2022-jp?B?WUpwa2xUdTFjb3pBRDZXT2RiOW5MSWgzeERYVDRYQXNreEszbGNUSlky?=
 =?iso-2022-jp?B?dDhnNXRrbGhqcXlzQ0p2TFlWUkk4WDhkSVB6NHVOVnQwbWszRFNtSmZI?=
 =?iso-2022-jp?B?MEFvRE5lTENrcG9JUXowNnJIeHRPMW1vNVY2cmV1VzhabUl4UkVlblBL?=
 =?iso-2022-jp?B?L2RzQjlPMGlkY2JEbXFXVElQcjc1U3EzM01RT3BwR25Bc05HMnloczJj?=
 =?iso-2022-jp?B?M3RwWHY3K3A4Ump3MHd3YmxTMUFGaXF6Z1Z4SnYzZkpwOUtoOFVic0NH?=
 =?iso-2022-jp?B?VE15MDN6VENRM0w1OEEwbml1TVJZNUlMMFlnRktJVXBRckFtNlY2ekIv?=
 =?iso-2022-jp?B?TUdHRlJxbksxeEZ3bHJhWndUNERhcEpPNTVEaklaWkF0VlNKQ0ZuMWFS?=
 =?iso-2022-jp?B?Vm8wN2RjeFE4QVRjSjAvdTFOUVJONlBDWlVPbFEzSGIwMWlydnF0SlVT?=
 =?iso-2022-jp?B?YUZXMjlRUzNsbVErUmFaaU1qMk1nc0tIQjZhVW5TcTBrQVZmTlhTZXJZ?=
 =?iso-2022-jp?B?emR4VUc0WnpsRnFFaTVzeU8wZk56WkU5LzVtalRKUWZVTCthMHV5aXFN?=
 =?iso-2022-jp?B?Q1pYZlJUK1dxektrWVhCTnYwQzRuRUhvVXU3UGY3am02eVZvdWo3QjhT?=
 =?iso-2022-jp?B?U1VsNDdTZHVZdnUwTGRzSlNWWm8zVGJibmxZWjNFN2JJYlgraUYxV1Vk?=
 =?iso-2022-jp?B?bnZhaGhQTGExeFlPK0hqLzN1Y0FCb2g3QlNWSmtSVkhhdXhOaGd5QWFh?=
 =?iso-2022-jp?B?ZkVGWThFNEFUa2s1YXlRVHNjWUlCblVHTms0ald3MGtRSENHNVp1aGFX?=
 =?iso-2022-jp?B?dnRNdThNYkR6YlBwM1ZTaWtzYjdvNDBKZ290bjdOK2RQTVlDcXdST1Nn?=
 =?iso-2022-jp?B?MWpqK3RtMkdTVmlEVFR0YzlYaUdtYS9OR0RlSzdMUnRpdGFDaExrKy90?=
 =?iso-2022-jp?B?eTJETm9HRjhYK0ZQd1RhbWFDS2dwU215UXdsUWhEZ2RPWEljVEswaFly?=
 =?iso-2022-jp?B?b1VwNi9tczg3dVF0cURxRUxWUzJsc3ltNzZzbnNEdm1leEEyOE9GTTVa?=
 =?iso-2022-jp?B?V0ZNQ2VqMnFkOWpvQjB5aWNZVHUzUm9HR1lTc3lwSnFJU0NoQkFOem1L?=
 =?iso-2022-jp?B?cXFHN1hpRjVJcERkV1EwQkV0TnF4TmpjdUozN095TG5qTnk5RUNnWlpx?=
 =?iso-2022-jp?B?a3JteXpoNDlBWjd3YnNWS0h3VVRVY0NHdzhtTHdHUFZ6NkozUTZ0YWtp?=
 =?iso-2022-jp?B?NmpGamp5VnR5dXNkUXVkS1VRL0dZclJzNDlFdzFySEV0UVUwUHY1dzc2?=
 =?iso-2022-jp?B?aG82TzdpalJLOGtSdXhDZWMwUXBMWjU3dU5xK3VNUHhlaWpSOVdSaERx?=
 =?iso-2022-jp?B?ZXdqSDVaM1BDVndtSDk5a0VZblUvRmxqYjF2cWF2QWxUZVk1VlNWVTVv?=
 =?iso-2022-jp?B?dEhhWW12ZjFzV0JWL1FnbnpUaE9pT01yZlpPUWoxWXR1aVRZUkNsNTA1?=
 =?iso-2022-jp?B?YWVoUkMvM1R4Zm9uMDRPa3BZQmsxVmIzc0JFSVdLVU52cFNucU1hUmZm?=
 =?iso-2022-jp?B?bGlNRDhrNWFUVEdsQUZzQzdueDF3bzJWS0VHZm1yeHFvK0xCMk5SdUZq?=
 =?iso-2022-jp?B?RXJFQS9qdXJzWHZJSFlxdFNpUkIxcmxRclBlRWwwaTN2R2puVzM5aE9B?=
 =?iso-2022-jp?B?QkVoRGZqTmp1VTVzS2pab0FmV3FET0I5b2ROUHpTYmRHYkVQZDVsNUVD?=
 =?iso-2022-jp?B?bHZIRlB6QmZrcGtEeTJJRkkxMWc9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?aVZpV1MxNzdlY2o0a3E3N1JjYXFraHY2OEtDejBOSUZLUkxPNnJ4cVRr?=
 =?iso-2022-jp?B?RFJvVGJscVhLUVpRSWptMVkxSGlybTZsM2JzTG16VFB4VTJuaHJaZmxY?=
 =?iso-2022-jp?B?MHdVVjJkNnBpaVZOY0FMQXRmNmFTK1pGVE4za2RWT2JxL0MzdVJNWGpm?=
 =?iso-2022-jp?B?cThKeE83cU9PU2JkNUJnQWhScmgzR3N5djBJajh0d2QxQjhBUTdncm5F?=
 =?iso-2022-jp?B?QTJPbVdNUXRjSUtHY3ZFdCtDYjY3YzBjeTNxYWVHdFlxeitaTENwbmla?=
 =?iso-2022-jp?B?SmI1YWdGNEFVSmluZThCdXkxR0NPVzArVmFJOUc4dUIrbmJJMW5rRndG?=
 =?iso-2022-jp?B?YnFSR3hJc0VuM1lNSGM1b21jWFUwU1dIaHhuTSt2dml3QXZ6QnYzdW9m?=
 =?iso-2022-jp?B?bCtaOTB5QXNzL0haUUw4aTJFd0lKbVNpLzI4c2RlOHpOWVNPazN3dU8x?=
 =?iso-2022-jp?B?WXZ5aGFnUm13Rmo3WTNjWE50K2FFQ1dXZEZKa0Q4Q2d5RnVzOG9VMytk?=
 =?iso-2022-jp?B?NkNuazkxR2Y1MzF6TFFUM2ZQUksyV2dkSGtrNkVVQmRka3kvOVQ1bTVT?=
 =?iso-2022-jp?B?d2dTSDJHNkY0bHg4VVFZMEtJQ1VJcmlMZEpaanAyN1AvYnVFS1N0eHk5?=
 =?iso-2022-jp?B?TndTWG0zb2k2Y2hZbGJVckRsWUlTV2xLMWx2cjEySmZuclRjREF4NjJ6?=
 =?iso-2022-jp?B?b0UzL3U0Znc0RS9WMnBBZXR3U3JpdlBpOWNKL3M4VHIrK2tlc2ZwWFFu?=
 =?iso-2022-jp?B?M3pHYmU2REdNdlVpQkFnejMzQmROVmRnVFJFVkgwa3cxRkZvR3dwV0w2?=
 =?iso-2022-jp?B?MUJneWJiSDErbmxWWThKL1YrZFZRSUJwOGowRDlNMVhLOFNKL1Y0d2c1?=
 =?iso-2022-jp?B?L2tCUnZ6SmVNemFXVTJQN1g4cXA1V2I0ZlBscjZkRTNvK0JweHNoWndi?=
 =?iso-2022-jp?B?ZlRmQWwrQncrRkloRFRNSkZnT0pJMDF1a25abFdaemNrVkFBcjNYdmNS?=
 =?iso-2022-jp?B?Q1ZERGVuSnN1TkZYRWVYcUpUZmtTOW0xenp4OGh6WnlFVnVxMkJzd0x3?=
 =?iso-2022-jp?B?bXZvT2JpQ3hZZjJJVnJhdTE4aDNoWG5RNlZhb0VGWUhLSEdObUlrQW1h?=
 =?iso-2022-jp?B?dXdZcVovMWZrRGNIc2lyNm5wTE5JVys2T1ZIRkFMeXZIYUVGMjRndDBV?=
 =?iso-2022-jp?B?SW4ybFZiMG1oRXJjUk1XZlYvcUJUU3Y1NUE2eUJEVnpBYzkvNU1BZXpY?=
 =?iso-2022-jp?B?L0drZUxGSU9NeTh0R3lRWW1FZzdXRHRIY3hUMWxjUGlwcnEzQWphamJZ?=
 =?iso-2022-jp?B?VnNNWDBzUzJYT1c3TzlYSkI1emhQangrUXEvT1JiS3lKbmZvaVRjb3hl?=
 =?iso-2022-jp?B?SFVsRjZrdHZocExGUE1HbjNGbHUzY0RiUVllRWp6MTBobkI3akZzL1R3?=
 =?iso-2022-jp?B?V0VSOFVMTDAvV0xEdllGSU9aeWxzWEJpWEVBcUM0L0NKMEdwaUFqWGd6?=
 =?iso-2022-jp?B?M09zQ1VxUllUVElVQ1F2ZnU2K0cwVDFpZnQrRGhLWTlZeUJTQXZ0R1lK?=
 =?iso-2022-jp?B?V09CaTlNa2FhQXI5UVA1K2JRZmEvR2piRTNHQWJwc29IU3Y3MlJWckhr?=
 =?iso-2022-jp?B?RXZBQzJ3dmN3NFczVXZza09vbE9vclZjcXhVak5IbVVlNVYwQUc3N256?=
 =?iso-2022-jp?B?eHZ2Ym1SRVJ2UXh2b2tRUU9mMmVnN1kvSWV6R1RBc2trQTV5VWVvUXVW?=
 =?iso-2022-jp?B?dmoxWG1ORlpNS21UWk51OE0vOUMwTXhUSG52TkRMM1lVdE9nSGNuMVZH?=
 =?iso-2022-jp?B?ekVpN09qQjRCZ05yNUlObVdobnErZ3BRZUU2ZE1lb2lXMDBSZlB5Wld1?=
 =?iso-2022-jp?B?ZTNDNzJNRUJIb2p0SzdxNVRPL05IWmhsQkFDOXFiUUtkWWZJOFRvSWM0?=
 =?iso-2022-jp?B?dmtDSkkwUmhMWW0xbEJiQTVqcjdnN2ZVeFIxNS9qYTVuOUw2TVRqQkl2?=
 =?iso-2022-jp?B?cz0=?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: da710b1b-e02f-4daf-57e6-08df6415d76d
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 12:35:08.1082
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB11562

From: Hiroya YAMAUCHI <hiroya@hotmail.co.jp>=0A=
Date: Fri, 25 Dec 2026 21:26:51 +0900=0A=
=0A=
During RSTP failover tests on two OpenWrt switches, traffic to a=0A=
silent station kept following the old path. The port remained in=0A=
forwarding state. Requesting a flush on that port removed the=0A=
software entries but left the learned addresses in the ASIC.=0A=
=0A=
To reproduce, learn a dynamic address on an offloaded bridge port,=0A=
stop sending from that address and keep the port forwarding. Write=0A=
1 to brport/flush or set IFLA_BRPORT_FLUSH on that port. Check the=0A=
switch FDB before normal ageing removes the address. This required=0A=
no fault injection or added delay on the switches.=0A=
=0A=
Add a synchronous switchdev attribute for these two requests under=0A=
RTNL. Keep br_fdb_cleanup_by_dst() independent of the notification=0A=
so that a switch-originated flush cannot trigger another one.=0A=
Leave bulk FDB deletes and the existing cleanup filters alone.=0A=
=0A=
Always clean up the software FDB. Ignore lack of offload support=0A=
and propagate other switchdev errors. In arm64 QEMU both paths=0A=
worked with veth and an unmodified dsa_loop driver. A separate=0A=
test build forced the DSA attribute handler to return -EIO. Both=0A=
requests then reported the error and still cleared the software=0A=
entry. The forwarding bridge_vlan_unaware.sh tests passed on veth.=0A=
=0A=
OpenAI Codex helped trace the failover, port the OpenWrt change to=0A=
net-next, write this message and run the tests.=0A=
=0A=
Signed-off-by: Hiroya YAMAUCHI <hiroya@hotmail.co.jp>=0A=
---=0A=
 include/net/switchdev.h  |  1 +=0A=
 net/bridge/br_fdb.c      | 17 +++++++++++++++++=0A=
 net/bridge/br_netlink.c  |  7 +++++--=0A=
 net/bridge/br_private.h  |  1 +=0A=
 net/bridge/br_sysfs_if.c |  4 +---=0A=
 5 files changed, 25 insertions(+), 5 deletions(-)=0A=
=0A=
diff --git a/include/net/switchdev.h b/include/net/switchdev.h=0A=
index ee5007064..d59f0cd1e 100644=0A=
--- a/include/net/switchdev.h=0A=
+++ b/include/net/switchdev.h=0A=
@@ -24,6 +24,7 @@ enum switchdev_attr_id {=0A=
 	SWITCHDEV_ATTR_ID_PORT_BRIDGE_FLAGS,=0A=
 	SWITCHDEV_ATTR_ID_PORT_PRE_BRIDGE_FLAGS,=0A=
 	SWITCHDEV_ATTR_ID_PORT_MROUTER,=0A=
+	SWITCHDEV_ATTR_ID_PORT_FDB_FLUSH,=0A=
 	SWITCHDEV_ATTR_ID_BRIDGE_AGEING_TIME,=0A=
 	SWITCHDEV_ATTR_ID_BRIDGE_VLAN_FILTERING,=0A=
 	SWITCHDEV_ATTR_ID_BRIDGE_VLAN_PROTOCOL,=0A=
diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c=0A=
index 6b1c06797..b01557b9c 100644=0A=
--- a/net/bridge/br_fdb.c=0A=
+++ b/net/bridge/br_fdb.c=0A=
@@ -869,6 +869,23 @@ int br_fdb_delete_bulk(struct nlmsghdr *nlh, struct ne=
t_device *dev,=0A=
 	return 0;=0A=
 }=0A=
 =0A=
+/* Notify switchdev only for explicit port flushes. A flush reported=0A=
+ * by the switch must not be sent back to the switch.=0A=
+ */=0A=
+int br_fdb_flush_port(struct net_bridge_port *p, struct netlink_ext_ack *e=
xtack)=0A=
+{=0A=
+	struct switchdev_attr attr =3D {=0A=
+		.orig_dev =3D p->dev,=0A=
+		.id =3D SWITCHDEV_ATTR_ID_PORT_FDB_FLUSH,=0A=
+	};=0A=
+	int err;=0A=
+=0A=
+	err =3D switchdev_port_attr_set(p->dev, &attr, extack);=0A=
+	br_fdb_cleanup_by_dst(p->br, br_port_to_dst(p), 0, 0);=0A=
+=0A=
+	return err =3D=3D -EOPNOTSUPP ? 0 : err;=0A=
+}=0A=
+=0A=
 /* Clean up entries referring to cleanup_dst's port.=0A=
  * If do_all is set ignore vid and entry flags. Otherwise vid selects=0A=
  * the VLAN (0 means all), keeping static and non-offloaded ext learned en=
tries.=0A=
diff --git a/net/bridge/br_netlink.c b/net/bridge/br_netlink.c=0A=
index 0a1dd507b..3526205c5 100644=0A=
--- a/net/bridge/br_netlink.c=0A=
+++ b/net/bridge/br_netlink.c=0A=
@@ -1043,8 +1043,11 @@ static int br_setport(struct net_bridge_port *p, str=
uct nlattr *tb[],=0A=
 			return err;=0A=
 	}=0A=
 =0A=
-	if (tb[IFLA_BRPORT_FLUSH])=0A=
-		br_fdb_cleanup_by_dst(p->br, br_port_to_dst(p), 0, 0);=0A=
+	if (tb[IFLA_BRPORT_FLUSH]) {=0A=
+		err =3D br_fdb_flush_port(p, extack);=0A=
+		if (err)=0A=
+			return err;=0A=
+	}=0A=
 =0A=
 #ifdef CONFIG_BRIDGE_IGMP_SNOOPING=0A=
 	if (tb[IFLA_BRPORT_MULTICAST_ROUTER]) {=0A=
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h=0A=
index fa4cc9d6c..d19317667 100644=0A=
--- a/net/bridge/br_private.h=0A=
+++ b/net/bridge/br_private.h=0A=
@@ -1007,6 +1007,7 @@ void br_fdb_change_mac_address(struct net_bridge *br,=
 const u8 *newaddr);=0A=
 void br_fdb_cleanup(struct work_struct *work);=0A=
 int br_fdb_toggle_local_vlan_0(struct net_bridge *br, bool on,=0A=
 			       struct netlink_ext_ack *extack);=0A=
+int br_fdb_flush_port(struct net_bridge_port *p, struct netlink_ext_ack *e=
xtack);=0A=
 void br_fdb_cleanup_by_dst(struct net_bridge *br,=0A=
 			   struct net_bridge_dst dst, u16 vid, int do_all);=0A=
 struct net_bridge_fdb_entry *br_fdb_find_rcu(struct net_bridge *br,=0A=
diff --git a/net/bridge/br_sysfs_if.c b/net/bridge/br_sysfs_if.c=0A=
index 621d62a06..cd6a43906 100644=0A=
--- a/net/bridge/br_sysfs_if.c=0A=
+++ b/net/bridge/br_sysfs_if.c=0A=
@@ -191,9 +191,7 @@ static BRPORT_ATTR(hold_timer, 0444, show_hold_timer, N=
ULL);=0A=
 =0A=
 static int store_flush(struct net_bridge_port *p, unsigned long v)=0A=
 {=0A=
-	/* Don't delete local entry */=0A=
-	br_fdb_cleanup_by_dst(p->br, br_port_to_dst(p), 0, 0);=0A=
-	return 0;=0A=
+	return br_fdb_flush_port(p, NULL);=0A=
 }=0A=
 static BRPORT_ATTR(flush, 0200, NULL, store_flush);=0A=
 =0A=
