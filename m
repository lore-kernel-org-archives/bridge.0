Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374935;
	b=1mwMYe7urh3BVsGg9xVFGKlBVTm5IlqYzYaukb1UFqiJ0ouV/510ya9OoC6aINGDtyQh
	 yxFEwfG3hzpB6Oad2CoRKeA77/9H9h1yazZRSkBNpHqtINKXeqWtH6LLfKHN9Xp2HFW9s
	 cdPZqf4bVUzTmjGs5nBv2LB8ZVoKsFGz2TWnFynXYkHIec7CiisEXwF7n7UpcmPNDUWn8
	 XGGwp8o79V9+OOLA/CQdo4gEtFmPh/8DiKvsM67/qkV/CWKf7J7MiTUQwiC/wHGYpPSEp
	 yKGFvcnt2NQ4/h8NRnQmygtdvkDdATNOfl3Vvn+/v6jHIDpAcKhiDVQ93iywgYlQDcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374935;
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
	bh=J562PrqBTWstWS/h7j9bdQRw9m86bbfF+Vg/hxoFQBw=;
	b=VKy0d/WQKuVStJGubdQ4UimjvquSl73mO7Tw0NzZAJfb3SAistPDr0u7DKtXWR/Fv5fW
	 RXwxDOILibb24FAFmp0ZdGqqevGsgRXWn6gs7zh2EtScAnCX1BEl2QeJDU63LAMNNh5PS
	 rcQ3/llGf+xIOVV+BoCSlW+zW0KXR3nChOjGzJM5RzWaVispmUS0imNkKzHK9oHPg2jRK
	 0o3Qyp1GwgfFs23fXUgstKZrJV3ZYMV4bakj/ZlNJ6hABdEKZuh4YFGHe/xwhs/YcTCKU
	 QsZ9Ef/Dupwda2IEOsCxJrF7FXyPssySqQBlgT+LwWmrXQWt2X45Lk84P41B2vjq+hQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.co.jp;
	spf=pass smtp.mailfrom=hotmail.co.jp;
	dkim=pass header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b="C6ukpZn/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.3
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010003.outbound.protection.outlook.com [52.103.66.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D91606A321
	for <bridge@lists.linux.dev>; Sun, 27 Dec 2026 12:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D91606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b=C6ukpZn/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RDrXRUtqvS+JLd3K3/R4Zwhbyodsr28Pb7owPYpdsZkQmuB20anzc6xl5HCrqD4ACyqF00+QdHyFMcRl7pwfvAZJKrrfRFFg4kYRpTyB/zbU1flezQn+EUp0vrmeG0YcEacu8b0g4sadr0ggoxShsJGfttm4U5GObWmmsuFw0s3exSLuF2vBXj6SPWiTNCfc0IJMh4Y7HHdpgaOPjXG1+CqQQL/8bho+pxxdNDFUIazKxR5c+uVKCGE27EnUre9qkHrYRhIoTiRNzlFakMdaM5eZULzLaAE9i2j29BIFcCcdbV6h5aVOVy6+Mm6euXrKUo7QDEzKNOUDOSSgLOG1oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J562PrqBTWstWS/h7j9bdQRw9m86bbfF+Vg/hxoFQBw=;
 b=xsNLNre6wW9yO800Qbi1fJc4kNM93AqWCqLWh/o9s4611RH+vkVilhzrDyP8K18GHHpGKbXr/Im+j2at88FdmVsda5VsHNnb4ZFEh++fNyT4ppvxfkpt2tLhdNl5DMv+v0x7O4ZBT5GKRxD+PBUQXWEzZ0gCDHQyxeF/V4NfRoa+o+/weqVnfEcnYsJapB5V/cTzEwxrijimmF8UtasyUETf3rndUz6qtm5Ob8k/d+4X7H7jNYBkL7whAe2jSK3l64b3AGXkKuELAmiQ2cmWYtghVInwRnfd5LFIuAQ1pTHG4FBMQahXfN3KXSssTYeHr1FGuIBEYgJnYEs/RC9VDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.CO.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J562PrqBTWstWS/h7j9bdQRw9m86bbfF+Vg/hxoFQBw=;
 b=C6ukpZn/zPlgnRS4FLV39HK5T6zQLj+fGkmMiQXBYV4gbb57HUb1fEXrnWad26FV5fEpj4eyWDRlfCpYEG9IbKHI9lUh1Zy2Bqs8N3rSQ/YLq+P6mE+uqM9Bq+XJU489p3aKc0ak/9C2Inzlo38tnJMWFnTw/WKD8zAkyQo9sQpxCZ12hozQV5aWn0vqtjD2l/EExi6E5sEIrUqLUqveruVoPbCnCs0WPfL+rnu5+2qn+zhV99Qc2Ce7kzKs/R6YYUMeaTrBz8VzYoL1Mp9qYAi8n39PcsE/ln4i5XLmOmZBuiyDi2x1DCeHxPYII7eqK8J2ynJjFo4PY1XJnlGyKQ==
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 (2603:1096:405:1b1::10) by TY3PR01MB11562.jpnprd01.prod.outlook.com
 (2603:1096:400:377::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 12:35:27 +0000
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf]) by TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf%5]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 12:35:27 +0000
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
Subject: [RFC net-next 2/3] net: dsa: fast age ports on explicit bridge FDB
 flushes
Thread-Topic: [RFC net-next 2/3] net: dsa: fast age ports on explicit bridge
 FDB flushes
Thread-Index: AQHdlf7AdnbzYdfab0GeYeG98zd+YQ==
Date: Sun, 27 Dec 2026 12:35:27 +0000
Message-ID:
 <TYRPR01MB1290179D24345806C57251A7F9223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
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
x-ms-office365-filtering-correlation-id: 1c20844b-529a-44dc-46ad-08df6415e2d9
x-microsoft-antispam:
 BCL:0;ARA:14566002|4040399003|15080799012|19110799012|51005399006|24021099003|15030799006|41001999006|8062599012|8060799015|31061999003|261223233016899003|24121999003|22091999003|40105399003|30101999006|261005200801699003|3430499035|11120399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-2022-jp?B?OXFacDZzcUo5d0RxVmdOZ0ZjeFc3Qi9ja0JIY0gwd1diQXFxTThWWk5Q?=
 =?iso-2022-jp?B?Q1IyVGlYZHNySXdlQU9RcndvaUk1Tm9OREpSMlNoMVRwNE5PYUVqSURE?=
 =?iso-2022-jp?B?VWs1bWwzVjBqYjN6aG4yWWVLNWg4Q2VtaWE1dTFDSUlib01ybHZYZ1lE?=
 =?iso-2022-jp?B?K2g3a01jTXdTcURvUG9EZldZdzZ2N1JLbVVkVStmeCtxVW1TMzRzN0d2?=
 =?iso-2022-jp?B?U3pMWHhkdlFaVW5USWdCZHE3T0cxREQ4aUs3Y1ArVGw3NFcwcXhUbzV3?=
 =?iso-2022-jp?B?WXRDZEhZdGhCZFNwQjhIa3dMbVNxRVRTcTdSWWtmcmwxYUhtZmVGdThm?=
 =?iso-2022-jp?B?blhyS0todyt6cTlXdnZZMStKZUJkVk5VUkhnMmhWeG1RY1ZTWUZNQXd5?=
 =?iso-2022-jp?B?MWZFUXNWRlNKekVWWmwwc2lyVlNoWnlBQ0F0eTJKNXQ2MzVIMjJYMG5h?=
 =?iso-2022-jp?B?OHNpWTZtMTY1aExiNmF0d1ZRdE1GQ3FqVy8zbHNOQnpUQjA3ai9XMURW?=
 =?iso-2022-jp?B?WEVaNWZTYjVFck1veHVhemgxcmRwWW5oaHhockgvUVU0RStvYlZ4aStV?=
 =?iso-2022-jp?B?cUVxM1AzU2d2LzRxYnl6ZUQrUXM0bnpBRXVCYXRiWXliaGVEUEVBcWlZ?=
 =?iso-2022-jp?B?YlRURmY5RXB1a1R3UXBOa25VVTkvcVZnUzJySU1nWXNBWWhHYWN6NjYy?=
 =?iso-2022-jp?B?RHFCSk1nTEhyTVJtNjhoZk9MYWR3VjUva1pIYWpOeVJia3o5SjJ6Y1hI?=
 =?iso-2022-jp?B?T3prQVFSTVlFQTB2S0x4bk8zaUFBWDRYdmJieHFwaUR6SmVtTVFabDJz?=
 =?iso-2022-jp?B?RFVGVWZFV2dDTEQ0OXhDYUF5L1R6ZW9xVG41YUZqdnNKV3VySXJ0NytP?=
 =?iso-2022-jp?B?MWpsSFRlTTVtWUxIMDhobzY2K0lQUzN0Z0lGOVZIK2xQUXgvMFN1RTVU?=
 =?iso-2022-jp?B?QmVWMDVsU2FiK1BoWHQzbEp5ZFJ6Smx4dVJ2YUFKckROS2JLaUFJNzFE?=
 =?iso-2022-jp?B?UGRoS0M4MTd5Q3JCdldBQnNrY2ZoaHBQeTdTbHQ4RFd6d01aK09pR1JT?=
 =?iso-2022-jp?B?cUZSdFlaNTBnaHFZRW44RVIrcytMMng4azh3QzlUaXhSRFdHWlRodjZk?=
 =?iso-2022-jp?B?RnhoZzlmcDJxYjk2cmdBeTRndWtxTmxUWlhNbUgwRjBWS3ZBYkR4Mitz?=
 =?iso-2022-jp?B?M3ZNN0FIZ0hQbTE5eFJnYmE3WTUycjFuREFOeEp3RktjYTVZUkNJa1Zi?=
 =?iso-2022-jp?B?dkF6MnRUS1lJL2JJVi90RHFES3AyQjlKUVdZdkxBV2x3TjdRMmtBUzBv?=
 =?iso-2022-jp?B?eHdUTENtS3RBY3RUb0t6Tk5VYWdWdllaRjhhSUNaekh1RWkwTFJqZVd6?=
 =?iso-2022-jp?B?eExSU2pIMzhpT3JPTWw3SFIxSHdLbFRvbVNNeVVDRUJwdzlESHJJYjZh?=
 =?iso-2022-jp?B?dTZkcHVzR3VRZGlOaGh3R1hGblYvWmpuTzRKcmVuZFdremRnVGtVNFpR?=
 =?iso-2022-jp?B?c010QUZneGFxMkZLYUhXb0Z2MnZhYmlWb2U1K3hnNlFONUk4RmZtc3hy?=
 =?iso-2022-jp?B?NmNnY0NNM1JrdFMvSjFUWjBaNEdJa200dU5CWFcxVHY2eVZCa1RMeUlE?=
 =?iso-2022-jp?B?RTFkM29oYU5TK1cwOUdWenVjNDV0MVR3NmpsRzM0RmVnMGhETnUwRGxZ?=
 =?iso-2022-jp?B?ZGJTalJsdGVybDFQMDc5UVY4cz0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?Vk9tQTl5Z0ExTDd3VWZQaURkc2hDODZwMllqeEFEajlIODBYckU2UGov?=
 =?iso-2022-jp?B?NTJNQ29sYkxCUmVaNGU2ZXFkSGc4VmIzanNWSEFGSExFQWtZTjRpWnMy?=
 =?iso-2022-jp?B?Z0UyYTQwbDFMcDBUZ3RNZnZWa0FOekg5WmV1c3h4ZlFZMHlOUWwxNzAr?=
 =?iso-2022-jp?B?SytZTmpaZ0F3TlRYMlJkSFZyVDZQU01Ca01YUGQwOE1WNWZGc2xsZzVF?=
 =?iso-2022-jp?B?ZlJOei9VcXFSQVBJWEcrRnhhMGJkeWVkQWU2SjhoL2VOQ1FVQjVXOEZt?=
 =?iso-2022-jp?B?NWsrVit5cTNJWXpNYkNFdk9ENU5iWGhCSWcxdklUelJXME9QV05SK091?=
 =?iso-2022-jp?B?ODBmNWZCMlFWNThocHl4MFMyQWdwVFFmZ1VEOHVKcWEvbms2WGJ5WEJZ?=
 =?iso-2022-jp?B?ZmpSbTVQdlBaTGpGSWRzaER3RnFXRk96VXhPaEZWY1JLYWtTem9lTlF5?=
 =?iso-2022-jp?B?VURxZlRuTXo0NEF3RWpkOUxuTXFKVkEvWDdYb29xV2xmOVBPSUJYd2RQ?=
 =?iso-2022-jp?B?M2k5VUt4NWpEUTVndzZaUU5TSXFDci8rdVBMYkZXMWZ2UW54eWRwL3d3?=
 =?iso-2022-jp?B?L3dSQkFZd3RqekYvN3FFVFMrZkdhRjJudmZ6TmpsNEhGRmFQcGJiUHIz?=
 =?iso-2022-jp?B?VkRwVG1TYjVwOGVLazF0WnFDdGg2WjhKUjNuSGp6VnVseUdOT1hJVzZi?=
 =?iso-2022-jp?B?ZTJzbTl0eTJrcjFiOU5YSVkyS3VmY3RhZUc5bEc3SXMwL3gyR3d4RTlM?=
 =?iso-2022-jp?B?SnNRN1NXZWQ4dnhSZkVwaFZNTWNlakNvS2NXYm1sdUdNTmRZYWVYTlRM?=
 =?iso-2022-jp?B?Q3VBVXlyOEFXQXV4OXoxdGQyQkh2a2JkaHYrRmVoaVpmYzRmUkFQMWZN?=
 =?iso-2022-jp?B?YmpOV3lZYUM5dUVTYjMvVGtULzZzcFRJdjV2bThpaWZYUGZrdDlOcml2?=
 =?iso-2022-jp?B?OWRtaVJHQzlqcWpjNVR1RU1hTC9KeVlnbnhOajlvb1NZNGpxTGpHSitW?=
 =?iso-2022-jp?B?SUI0MEpSUzJDL1NDSmovM3NuYm42aHJPTTh3WVg0ejFSbjlkZDRjN2dy?=
 =?iso-2022-jp?B?N2pYZ1VxMDE2WndTQndzOE1GQkxqc2hnVDQzdjNNUjgrN2IvNCtkY0RR?=
 =?iso-2022-jp?B?SW9YQlFSVHE2NFNPK0k1ZzI5aVlMSk1GVFJhckFwdmhVSGFISGVYUThz?=
 =?iso-2022-jp?B?V1dqNFZBeTl2WVFMaUl2Ui9MTWp6WnM4RDB6ZGV2WTBtSCtycy8yRkxS?=
 =?iso-2022-jp?B?cWZqQ2FUYTVncW8xanBEQjZPRGlYcHZodTRqd2hITGMzd2tzUlhLNzcx?=
 =?iso-2022-jp?B?S1dkZERXSkMzSzJvMDMrZVV0Z05SMjFBR3laeGU3SGRyWGRTeENHd05Z?=
 =?iso-2022-jp?B?S0FKRTZQUDMvbzNZZFdWc3BSUGduMzNaNFdKQlJQd2dIbTF5N0p4WTl3?=
 =?iso-2022-jp?B?RnFIQWJqWHdraXVISmg2N2VIMUFublc5RlJGZm9GeEhEQmF6MTlVSFg3?=
 =?iso-2022-jp?B?aURBcjhibndNb2g0dUh2M3o2dEcySGJhNFI3MUVLeXhNcDh2dnFHK0wr?=
 =?iso-2022-jp?B?YzkvOTZQcUN5Q01PcXFYdjROL05aZUFZR0k0NHBwYkJDcW1uOGNORjVF?=
 =?iso-2022-jp?B?c084OHlITFFWQU8xck4zOEoyNHBudGl5Unp3NjdxNzJCa21NZUFKZWho?=
 =?iso-2022-jp?B?K3hxRjZjaGEzL2k2V0RkV3AyYy9VRzFGZWg0WGRvNGlXbzFkblJ3dFMz?=
 =?iso-2022-jp?B?aWMwTDJVNVo4TjhWcE5QNVZsdlZEQVZlUkxGcHVUbFlPNTJOYzlBNm9h?=
 =?iso-2022-jp?B?ZEJHNkJEclY1Q01LaUd3dUoyeEs0bVlyT0FmaWRwR3NjU0hTbEYrZllp?=
 =?iso-2022-jp?B?K1RzOEFiYmovamdHcTVTR1piUnpZVE1vUGhhVVNIUTJ1L2xVMHFWeFJi?=
 =?iso-2022-jp?B?NVpwdW5IajdmNXp0aHVqSXJMdnQyY093QXI3MEZYUUpnaktnRnJuZ1px?=
 =?iso-2022-jp?B?MD0=?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c20844b-529a-44dc-46ad-08df6415e2d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 12:35:27.2827
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB11562

From: Hiroya YAMAUCHI <hiroya@hotmail.co.jp>=0A=
Date: Fri, 25 Dec 2026 21:26:51 +0900=0A=
=0A=
An RSTP topology change can require relearning on a port that stays=0A=
in forwarding state. Flushing the bridge port from userspace can=0A=
then leave the hardware forwarding to the old port.=0A=
=0A=
Handle the switchdev attribute on each DSA port offloading the=0A=
requested bridge port. The switchdev traversal already walks the=0A=
lower devices of a bond. Call the driver's port_fast_age() directly=0A=
because dsa_port_fast_age() would notify the requesting bridge of=0A=
a second flush. Drivers without the callback keep the software=0A=
fallback. The void callback cannot report hardware failures.=0A=
=0A=
On a NETGEAR GS316EP and GS750E with Realtek drivers ported from=0A=
OpenWrt, ustpd wrote to brport/flush after receiving a topology=0A=
change BPDU. In six trials per switch the hardware retained the=0A=
old entry every time before this series and cleared it every time=0A=
afterwards. A dynamic entry on a different port survived. Neither=0A=
fault injection nor a timing change in the flush path was needed.=0A=
=0A=
In arm64 QEMU, a test-only dsa_loop callback counted calls for=0A=
brport/flush and IFLA_BRPORT_FLUSH. Each request went from zero=0A=
calls to one per targeted port, including both members of a bond.=0A=
There were no calls for the control port.=0A=
=0A=
OpenAI Codex helped adapt the OpenWrt implementation, write the=0A=
test instrumentation and changelog, and run the comparisons.=0A=
=0A=
Signed-off-by: Hiroya YAMAUCHI <hiroya@hotmail.co.jp>=0A=
---=0A=
 net/dsa/user.c | 8 ++++++++=0A=
 1 file changed, 8 insertions(+)=0A=
=0A=
diff --git a/net/dsa/user.c b/net/dsa/user.c=0A=
index d4c855271..3a32bc494 100644=0A=
--- a/net/dsa/user.c=0A=
+++ b/net/dsa/user.c=0A=
@@ -594,6 +594,14 @@ static int dsa_user_port_attr_set(struct net_device *d=
ev, const void *ctx,=0A=
 		return 0;=0A=
 =0A=
 	switch (attr->id) {=0A=
+	case SWITCHDEV_ATTR_ID_PORT_FDB_FLUSH:=0A=
+		if (!dsa_port_offloads_bridge_port(dp, attr->orig_dev) ||=0A=
+		    !dp->ds->ops->port_fast_age)=0A=
+			return -EOPNOTSUPP;=0A=
+=0A=
+		/* The bridge already takes care of its own FDB. */=0A=
+		dp->ds->ops->port_fast_age(dp->ds, dp->index);=0A=
+		return 0;=0A=
 	case SWITCHDEV_ATTR_ID_PORT_STP_STATE:=0A=
 		if (!dsa_port_offloads_bridge_port(dp, attr->orig_dev))=0A=
 			return -EOPNOTSUPP;=0A=
