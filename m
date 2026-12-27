Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798374959;
	b=2SWYaBvdH6NJ6eObgx6rYKSWkZz5UNjlNuK92QKIGsNmLPzOj30G+0Pn0bu/CweXXRbJ
	 aHN+jIic4P+z+9XOmhJ/SxDk7yYtgG7dt1kSFpDPprStqhDzzWKJnwVz1wp8YsR5G2eMK
	 ZjOJh+T3HvkpFAcG7xJPakmpN2btnrm82n0D5m3Z/y3QX/8vrwlUKDymxi55bgvCiMc0v
	 yFIj/CTToB2DkTukIhxefkAsFakZ2ga/6aqSp8X9oxYzW0KfKQGlCPCxRDf6At5Jyo2Eb
	 srMGlzZyqPJQuOigI4fN62uq9cKDa6y0tuf0QJyNfUU1a9WOMFPkF7brjUM1C9HSeZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374959;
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
	bh=7z28u/2pyttvRPlEHevp03byFvU0e/+Qs74/UEtq85k=;
	b=bni4i+lNAHoHSKPEp65I8QSBoZSkv8EyaEE1G7A7KYbT9YXDTQ7iMYcKrJmYcb3/7/fr
	 U9uhKSRiucsIkLjwJ6g4hUOuWHeTb5pVIM046oi8vnl4V/lVAMBNcJJxVuj4bZoUQa8mD
	 d5tcfMmYN4Gb2tEEh9tWF79pBXy6LaDtkdtU9UVcEhuK7AFMZhfX8Yw/ayBWzhUer3w8F
	 KATMslyQDlnBP1DslScmLTXYLFBSpqsT8Rqrhhu6HQtOxJUDMmBX9jzh5HBEQXseAHnMi
	 4mK/9l6jSsWQc3ZG/AnZFbI6pRFI6pkm4xcMhT+Qpx9UNGPbojVROsO2jujtlmJLcYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.co.jp;
	spf=pass smtp.mailfrom=hotmail.co.jp;
	dkim=pass header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b=kkibo+6Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.4
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010004.outbound.protection.outlook.com [52.103.66.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F7C606A321
	for <bridge@lists.linux.dev>; Sun, 27 Dec 2026 12:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F7C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b=kkibo+6Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x6SxPbZhpyBdXYlS673QyPinPPwriEAXItuRw3Sb0+zZCw/q2csfBkG+mrnCIdUyFlzWcNmhdIovkzuPkGzS3KEbhHmcguVjm8oZUyZQLqJlXwUHM69LxLMz8tvPA9gRj8SHFc/MZM7aRqLeXrULInF7laKPyhus5SQsrGWcTMWjXxSRpAW/PhQuMdxM0yJh3l25TDVKx1R0mTco9uVkHHxS/77yjrzw3E8Wc396aoZGt7eMe61a5gGgb+bJqBSUwUnJcBPYfObBVjLn7OWSutUtWdY8iuBZuJFfVY8T9jV5fRZ8xuIDQbSxeLE8FOxv6b8RGHgrb5BMPkni41tbVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7z28u/2pyttvRPlEHevp03byFvU0e/+Qs74/UEtq85k=;
 b=ZO0kkFhcjxbmaaWzAIyqWuvkNzN2Cm1mxdPLq57ARJQtLEkQsAmA3iYRUyWmdnhd3CYherxYEju638CoNL9K/Eoz9lP+82youlzYd9WhlyVCwwXrYHcMpoM4zoCtdKtIJS8H1YqgqN6VdKtFt3h4qbDFW6VaW2Fgm4AwNGGXAO2mwi3dMCvaU8K+gQKmCqQ9OoOSlNywwAZxDlqAHZT/19oPjKu7QNMbM91VpLRM0L6JxLNMI+bI1LOZMSiXFedlwT1EhmGALzyv4DlsH1/+5IsFRFVSFNGEkxzOkOqwT8dwVGn8lq7jyDJZsirrxxXSiTIIMgm2MY7kkl62UggSQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.CO.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7z28u/2pyttvRPlEHevp03byFvU0e/+Qs74/UEtq85k=;
 b=kkibo+6ZCkDlpFB9NsbHlWZzjXWwO45WrjhyOuOB6jTgEM8Fh/tBP1bjhckEII17G2WQl0RryQTp0dcmYkMoGn4H/g3K+LVJ4RPTbKGKc25SxJ84kR0pJ1OEsyUUbq4vLKTJcbY+fR1ZAdgpUXpL+5CMx7bwmSRsLSWBju5ObYEGPyvCh3Wk3NEv9MU1O/kbKZmuj7v3WV3lCTIZR958JJdvZcb3TE7riag2U/R9T26VJ+l3ma0UtCgPcqMOm368WzdLzivL9+LZiURifGNrz9AhihIoEYzuy6MazdcwSYOG/qTQuCkBIOqG8eWmWu4xq5OlaUBJDbs5ZnNUcl1W+A==
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 (2603:1096:405:1b1::10) by TY3PR01MB11562.jpnprd01.prod.outlook.com
 (2603:1096:400:377::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 12:35:52 +0000
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf]) by TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf%5]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 12:35:52 +0000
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
Subject: [RFC net-next 3/3] selftests: forwarding: exercise explicit bridge
 port FDB flushes
Thread-Topic: [RFC net-next 3/3] selftests: forwarding: exercise explicit
 bridge port FDB flushes
Thread-Index: AQHdlf7Pq2DRpXRvF0WRHUfnfG/W6A==
Date: Sun, 27 Dec 2026 12:35:52 +0000
Message-ID:
 <TYRPR01MB1290173BC30306A741E4F13529223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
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
x-ms-office365-filtering-correlation-id: 595f3b18-c061-40ad-827b-08df6415f1ec
x-microsoft-antispam:
 BCL:0;ARA:14566002|4040399003|15080799012|19110799012|51005399006|24021099003|15030799006|41001999006|16051099003|8062599012|8060799015|31061999003|261223233016899003|12121999013|24121999003|22091999003|40105399003|261005200801699003|3430499035|11120399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-2022-jp?B?WEVKOVJRNjlJTzNzY3VTcHF1T2JjL05oSEZFMjFJVXg1dnAyWkdUcURO?=
 =?iso-2022-jp?B?UmRJdEFuQTRvOU5UV3FPWHZsSUhsdG15YW8yeFE3ekJEYkU4UzRCaGlI?=
 =?iso-2022-jp?B?N25jZ1dVYzZRRzUvamVhM2FVMjJGVFV6dmxTWmdXY2dNclFDUE43cnJa?=
 =?iso-2022-jp?B?dFJPTGZFVzBjRHVFajhEb0J4cVlVWFF0cG05ZEtHcHAwOFAzbDAyWmZI?=
 =?iso-2022-jp?B?Ni9ONXI1b1RRUzR4R2VwTG02aUhpRVVqckNWKzVKVkc1NFo4VkMrVFJ1?=
 =?iso-2022-jp?B?TnRFdHdyZDd2TmpKd3p1OVJ5RmVscDVoeWVkNUV1TEI0UFRaaFNsM3pl?=
 =?iso-2022-jp?B?MThDdFNpVTg2VGNDN0d3eWVjWnRKbFNLWWJWc3hBSGVZZGdiMzM0dXQ4?=
 =?iso-2022-jp?B?OG9DOUl2d1dZTUJyU3B0S0NRYUNGVDY5ZTV2VGk0WnVaS3JnWklNdW9k?=
 =?iso-2022-jp?B?dG44V1A4U3ZBMHJUekhJdDVuVHJ6eVRLNEpPWGV0ejZnb3FPNVVtMEFu?=
 =?iso-2022-jp?B?dnBIclg0TG54ZGlPQ0s1WFFWcHpYNjhraHpyNnFOWitqVjczM20wcVpz?=
 =?iso-2022-jp?B?aFozb1Z5THMxNDEwSzhHeVlBR0NFWUljWmFMMHpWenBJcGFVYnpySGdU?=
 =?iso-2022-jp?B?MWRDbVpkckFsaEtJVWdSY3JlRXA2dFRIQlNXZzJJcnhmei9mckd0Q3RR?=
 =?iso-2022-jp?B?ZDA1bW50RHNsQWwrdjEvTG9uMGYwQnlqcGg2c1g5RHM3WWNRWFl1YTFj?=
 =?iso-2022-jp?B?dXVBRm5JVzJMWC9xM282aFVha3gzek0wSUEwa0w4WW45c0dKdkl1eXpU?=
 =?iso-2022-jp?B?WkdPbjM0NTlKWS9rUGZwWDJSallETDdRajhUYUs5aVZjTW96RlloRnNK?=
 =?iso-2022-jp?B?UDlQaGpjcUVwRVRDWHhuNVZMcjlyRnl1b2VwMjZ0VkNYcFR6RVB2RGlP?=
 =?iso-2022-jp?B?ZGMvN1MzUXlwaHF2STVDd1A5NVR5dFAwU04rVHpsQnZpUWVzWlZvUUlQ?=
 =?iso-2022-jp?B?citMNURwL2hXNGNJZXNlQkpiNll1SUlWUVVpQW5CbXVvYXMzeWZDOXNz?=
 =?iso-2022-jp?B?b0NJb0xmVzcrMnhId3pUK0NHMERlcm91a0dyNmszeTM1L1hSK0JVTWRQ?=
 =?iso-2022-jp?B?eDlSaU1pZWd3eldWMkhtcHZnUDZtOUM1TlZTZ1N0MEJhTmpyUFlMdzdR?=
 =?iso-2022-jp?B?YWwwaWo5NzErTGxBMDRmbkRZbXhjSFRlaGNYZ2FlR3gvaDR1b0JxN1Ju?=
 =?iso-2022-jp?B?eVhzNHZmTmthWEk4ZWkrTU1ZeTAvZzZjdWdZVzdNSFhzTHB2YTZ2REZB?=
 =?iso-2022-jp?B?RXluUmZuazVTdTZPZEk2TUM5Z1RGZVgrVlpROVJ1UjVBM2VqL01mNW5K?=
 =?iso-2022-jp?B?OWZjaUx4alhlNVFwaWs1ZnRJamJnNGxDK1plejUvOVB4c0c2elIwcmpt?=
 =?iso-2022-jp?B?N3dzdW1JQ253bnJqUXpvSzlQS3NuUkNuQ21RVUlSNmo3Uy83bnJWSm9h?=
 =?iso-2022-jp?B?dXB0azRsakRJckpxRVI1Z1NHQXo5SnB3aVpkU09hRjdYL3I4ZjZzNWZH?=
 =?iso-2022-jp?B?N0NnYzFnWkpzNllhaERXR3pScWVaVjM3R1c0VG9ITmhiWkFRemVJSnFn?=
 =?iso-2022-jp?B?QllqRmlvdERIY2tJeWtRRWhVa2xXa3N0WWtSWnIzWEVMU21GbkRGcFcy?=
 =?iso-2022-jp?B?OTg1eHlTejFjVnkwVmIrUGxKSkxBM0RCWUVuOStsd1M3Ukh0Wjcwc3dS?=
 =?iso-2022-jp?B?RWFuZHNmUE00Q1NTSGxWcUUveUE9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?RDlNYWFVQjVwNnNKNEs0by9OS0xyL0s3VGpsYVY4RlVnRWFQcUVORTd2?=
 =?iso-2022-jp?B?TDJtT1JjbmJrRzdGVU5zZDZIa1B0emlacndUUWhPOE0xMUR6K09wV29q?=
 =?iso-2022-jp?B?Q3VjdStsajAzQjRZYTVKemVDVUpXL3dVa2JHeWIwTXBackJlSk0vNlp0?=
 =?iso-2022-jp?B?WHVjT3lFYlIxbzdpMUFabWhua3ZDaEliWGtzdGR3a0cvM3YwMThTVnRo?=
 =?iso-2022-jp?B?Vlk1ajdkRGhWSklnYnIreXZ5QldDOUlnbzFMdlVzdjY5bkh5bVk5d0xG?=
 =?iso-2022-jp?B?bW9ReEprSEN2NXhIaUJkZk40eElvZ3E0QitpeldHMUdGZW5YOE9EUjJT?=
 =?iso-2022-jp?B?MlYrSG1SN2k5aUUvdm1sODZrTyszWmg3YURhRjZGblRkQjl3WFFLREkz?=
 =?iso-2022-jp?B?aDFvcUQ4a3ZtUVJOQzk2bmxtMmhPQUxIamE2R1ltUHk3M3dXWkVCdmxo?=
 =?iso-2022-jp?B?OXEyWVJmQ2xSTVFwa1FKdUdaNy9DM1FSaFRHQjhrdEhPazNuS2hjN1RT?=
 =?iso-2022-jp?B?TkJXb3M2d3NtZTdiTWJYSTZRT1d2enJRcWhqT0w2MzV6VG4rUWZoSEF5?=
 =?iso-2022-jp?B?QkZacVNNRTQzY0p2dkUwYlQ0TzM1NUNBdmY3U2hqMGNsa3JEZWJNSlBP?=
 =?iso-2022-jp?B?OHRsV3hKVzdBeVJDVE9SUGRkWUlsTmJteDdDOWhmM1JBelBpaGhSaEJU?=
 =?iso-2022-jp?B?Y1BtN3MvZFZ1cHpUeXBSYk5kSEZzbnhXbE5wRnhNWFZSbUJRa3oxaWU1?=
 =?iso-2022-jp?B?OTUrUm5JNDV0NnNjRzJVRzRqOFVmdlBhM0JMU28vWFN4cUxudFlESjVR?=
 =?iso-2022-jp?B?RmZRU1BNZ2J2L3JrRVVzL3RFVHE3bGdtVG50a1hhcTI5WTJabU42c1Rx?=
 =?iso-2022-jp?B?MGhCUmNRZDYvUnZXOXp1SUNXQmRiWjEzL1gwWHRSb3QrbWJFaWxIbFRP?=
 =?iso-2022-jp?B?MlR1bXY2dWJ0RENwbi9tSVl5a1pzRVhINVk0YTRYNW1DUWpFc3FNYzJV?=
 =?iso-2022-jp?B?bVg5VEo4dWw4MnB4elQ3SWw2MjUrQll4MWdENWYrdVVKVWlMa3RBVHU2?=
 =?iso-2022-jp?B?MnIwVG9Vb28reVNNbEpTUGxHYmNML01JZ2poTE5YdXliVzJDMUpyZkY1?=
 =?iso-2022-jp?B?S1lyQUloNnFIYWNza3BuTUdzZkMvcnVwZHpNRTlZd29ZQUtKaHU1ZXFP?=
 =?iso-2022-jp?B?YzNVbjVPZDhaSUNYcUM5aUYyVVUzc1pmMkRJblV4cDhoV2VlMUlueXp3?=
 =?iso-2022-jp?B?WHkvcW55NGpUTk8rRmp0aVN0RFdkRFUvUEtNUGtkNDlxR2M2U21UbTVS?=
 =?iso-2022-jp?B?elhPeHJJcElLSXdXZ1JmMEpJZjAydGpJWUQ5aEJXdWpZOVBEdmVhL1FB?=
 =?iso-2022-jp?B?TDhuSWFGWVExVjJHT3hEblZZQXZWeVR4Q2RkYy9wekgrTFRLbUQ4Z3lm?=
 =?iso-2022-jp?B?S0tpN3FFNUxxQUVMWENHUml2RzVLTjhVTFE2bVJEc0hhdm9ISjhxYVht?=
 =?iso-2022-jp?B?dkFmVUd2eTZ4cytlc0g4UTZnSG1iMElVeXBHeHVwTUMyQk96Yy9TWnA2?=
 =?iso-2022-jp?B?WnZZZjVSZ0o3SkVvQjlBNmxVb3RpVUtxU0ZweWZCc3NNSWwrWkY1dXFt?=
 =?iso-2022-jp?B?MVVXVHBvRGh0TmVLK0JBSkt5a3pISFk0d3VQNzh5UEpjUWZPTXp2WWRQ?=
 =?iso-2022-jp?B?SHNCRFQzRitzOEhSUkxRUkhUUmZ1RjBQd1pxVEZDazVIbmFnTmhoV01m?=
 =?iso-2022-jp?B?RFpMTUovVCtuNzBIOWs3YVdEVEE1WUIyT2U1cW9GTkl5K2M4NGQ4M1lu?=
 =?iso-2022-jp?B?RzFzczY2VVRhZHMzMVdQZlpLT3FmKzJ1c2ZYdVJyT0V4QnM3d2FrL0Qy?=
 =?iso-2022-jp?B?aDBiSjN4dnZobmNRYWMyWUhKT0xLV0I0WUN4a3RteFNRTjZ1NFM5VVVG?=
 =?iso-2022-jp?B?Wi9nTFRoNVVQd0svZ0ZBbkx6WjVWdG90ZmZaVXdJT2ZUS0lIZm1EekxB?=
 =?iso-2022-jp?B?Zz0=?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 595f3b18-c061-40ad-827b-08df6415f1ec
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 12:35:52.5774
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB11562

From: Hiroya YAMAUCHI <hiroya@hotmail.co.jp>=0A=
Date: Fri, 25 Dec 2026 21:26:51 +0900=0A=
=0A=
While testing RSTP on OpenWrt, the bridge FDB alone did not show=0A=
whether the switch still forwarded traffic using a stale entry.=0A=
=0A=
Learn a source address, disable unknown unicast flooding towards=0A=
the source and confirm that a unicast frame reaches it. Flush the=0A=
port without changing its forwarding state. Another frame for the=0A=
same address should no longer arrive. Repeat the learning step for=0A=
each of the netlink and sysfs interfaces.=0A=
=0A=
Run this in bridge_vlan_unaware.sh so that the DSA wrapper also=0A=
picks it up. All eleven checks passed on veth in arm64 QEMU both=0A=
before and after the kernel changes, as expected for software=0A=
forwarding. The new selftest has not been run on a physical DSA=0A=
switch.=0A=
=0A=
OpenAI Codex wrote the test and changelog from the OpenWrt=0A=
reproducer and ran the tests.=0A=
=0A=
Signed-off-by: Hiroya YAMAUCHI <hiroya@hotmail.co.jp>=0A=
---=0A=
 .../net/forwarding/bridge_vlan_unaware.sh     | 37 ++++++++++++++++++-=0A=
 1 file changed, 36 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/tools/testing/selftests/net/forwarding/bridge_vlan_unaware.sh =
b/tools/testing/selftests/net/forwarding/bridge_vlan_unaware.sh=0A=
index 2b5700b61..f44f132f9 100755=0A=
--- a/tools/testing/selftests/net/forwarding/bridge_vlan_unaware.sh=0A=
+++ b/tools/testing/selftests/net/forwarding/bridge_vlan_unaware.sh=0A=
@@ -1,7 +1,7 @@=0A=
 #!/bin/bash=0A=
 # SPDX-License-Identifier: GPL-2.0=0A=
 =0A=
-ALL_TESTS=3D"ping_ipv4 ping_ipv6 learning flooding pvid_change"=0A=
+ALL_TESTS=3D"ping_ipv4 ping_ipv6 learning port_fdb_flush flooding pvid_cha=
nge"=0A=
 NUM_NETIFS=3D4=0A=
 source lib.sh=0A=
 =0A=
@@ -94,6 +94,41 @@ learning()=0A=
 	learning_test "br0" $swp1 $h1 $h2=0A=
 }=0A=
 =0A=
+port_fdb_flush()=0A=
+{=0A=
+	local mac=3D02:00:00:00:13:37=0A=
+	local method=0A=
+=0A=
+	# Keep the port forwarding. With flooding disabled, a frame can=0A=
+	# reach h1 only while the switch still knows the destination.=0A=
+	bridge link set dev "$swp1" flood off=0A=
+=0A=
+	for method in netlink sysfs; do=0A=
+		RET=3D0=0A=
+=0A=
+		$MZ "$h1" -c 1 -p 64 -a "$mac" -t ip -q=0A=
+		check_err $? "Could not send learning frame"=0A=
+		sleep 1=0A=
+=0A=
+		flood_test_do true "$mac" 192.0.2.100 "$h2" "$h1"=0A=
+		check_err $? "Learned unicast was not forwarded"=0A=
+=0A=
+		if [[ $method =3D=3D netlink ]]; then=0A=
+			ip link set dev "$swp1" type bridge_slave fdb_flush=0A=
+		else=0A=
+			echo 1 > "/sys/class/net/$swp1/brport/flush"=0A=
+		fi=0A=
+		check_err $? "Port flush failed"=0A=
+=0A=
+		flood_test_do false "$mac" 192.0.2.100 "$h2" "$h1"=0A=
+		check_err $? "Unicast was still forwarded after flush"=0A=
+=0A=
+		log_test "Port FDB flush via $method"=0A=
+	done=0A=
+=0A=
+	bridge link set dev "$swp1" flood on=0A=
+}=0A=
+=0A=
 flooding()=0A=
 {=0A=
 	flood_test $swp2 $h1 $h2=0A=
