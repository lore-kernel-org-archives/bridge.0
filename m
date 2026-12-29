Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798566311;
	b=XO4mt2tEjSsqbFjyquoIH8KCP+AmIZKljt+XsQ+pUFxUh4ESMkY3TMNKluL0hby7H5r0
	 z5NUoX4V73ah4q8PpXu7+6+ZbJiU9m1c7+KC31HQr7U9yfzL/TjDXDYcHeyNJrwBV4jkz
	 GKheOzcpjfadanjyeaxygoawjiyD/bWFn5QRNjioVrw7YmA4hoTjTPO3rXAdPa3ED9Ahv
	 CO29nTGBK0FhwFjxmW21zDQH9Sc2yGoYI4bn5isrsRyPeyuxMCrQa9ODn773ZUwTY7HSm
	 B8DgcBXl6DDqM8JZ0/G2oy+xGKSD61auP6CypWwXkXhrysokS0tJf9GlUEc/puPYveQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566311;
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
	bh=hqtoEEQdi0bbSVQb+cGEvKP3gPlcEmhRP8cxm/J7Gqk=;
	b=d1T7TFETEzkNt4U47D2bBes7rFEcVcuD5iqD/kfNZE7SEap9D6i1yFHKaiJIJZI35YmS
	 jEZNCn99NFurQVApYWo9vpNu2bjOWCB/AJCTaJr+zwxNA4ajRfDDXsrNSYfxsdTACSiA2
	 qlFMJhBfXsNJrMzUBIPzydK3raZcKX8srgxHMCxUUSB5uJSFYuxEyQSOYcmGbafih1QF3
	 ES/tbA6wt80FmWMERoAKIt6g9W0/8N/789tmIGW0uNwRUfkrhy7YvIGQywXffE3JwIYTN
	 L2LOO88lbTAdwrssLeE8QvQQViGDu4BHJRKesj/tuUkkNu8hTyRx68POTRAdLIs1ivA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.co.jp;
	spf=pass smtp.mailfrom=hotmail.co.jp;
	dkim=pass header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b="k6wA+/c9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.31
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011031.outbound.protection.outlook.com [52.103.66.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82030606A68A
	for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 17:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82030606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.CO.JP header.i=@HOTMAIL.CO.JP header.a=rsa-sha256 header.s=selector1 header.b=k6wA+/c9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ctzl5gIpxL5q7cOvowHhx717W9A7GsfjejVQt9as4wXKEgHDsagqywTmGUW70MBKzdfLMchmZm9pesyeeERSDi0PlDs7nrIDqEQNE3TJ3cLw/Gvj/LcgNgGrUuAiGvaczuUl41B1he0O1oa2LOiZLonIolPLV4rPTF2Dk2Zd9sNPLOiK0om/ps/WknFMIYsZDzkbzKvtt9asqY+O/Z1qBmdGYATN0SbfeVJYQc4Ycu0LK/FvpqclAdh6oLmLkGsR8oxXguEs5WdrdI+mPb2N3KawYAjA2FwPwcOwnJE/rVY/P05pLWcWiK7qd8voLYD8jHBdERhs6nL+clQ2/ajm6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hqtoEEQdi0bbSVQb+cGEvKP3gPlcEmhRP8cxm/J7Gqk=;
 b=oFwzBkSBbb9Q4OYEbF1kNyuDOYQZnQF85Pk4Q9tVrtXEYzjGXIyYjn11DYjsc4V9I6mt7C0+4kseYVx11R7jOF4Cdx6xIj+CCafS8gumeuBj8ZTe9DF/jOnlwUpceNAvcD+tDQKEkewhKnzIoI8pyqvKw1CawSW4f/OyYnJ3EdwFxpfWr5c562GuXiEBtJDkO4q0t00Z7T7vr3fJDQGmrJn4YXIsCSEg+tR1wWTS8UlpFhZfvUwb3hsN6nMlwdqw2Oa9xSIY52Hzu/snDu+7uyr1plq3WAJ6bjyonx126aLWlO43pBmVMCM32K7da8DfkdVmUJInowi+VGGaupbbsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.CO.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hqtoEEQdi0bbSVQb+cGEvKP3gPlcEmhRP8cxm/J7Gqk=;
 b=k6wA+/c9wfrgPieclrbCmJZdGV3PtHSdvFnALadQ3AOw6qRLD1gBm6qrgRIVTuV930pQbotUYukKThJZtG17aDWItRM0lKL56OKKOeESUjdMONyR3gTZrj9T+ncS+hefArnpcA/dp9ZgQEKZ+wEEUD9/y+Mq7sUMZTCUNTN+6hVFedgLYzNQ5s3WUmVyabGoMD2kfnNLw0QHcCL+hadc2/D4za4okOavWkNA3YC6JunSqOggHXiYqi8Si6uaPLcx75krcOT9gFCl52vb6ta86TZCMm0w48OtFR+XtGZpujxFuqzP+M4aCfwsv61i8ze4r22YGYtuLm3cCDtx6jeKUQ==
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 (2603:1096:405:1b1::10) by OSOPR01MB302911.jpnprd01.prod.outlook.com
 (2603:1096:604:518::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 17:45:03 +0000
Received: from TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf]) by TYRPR01MB12901.jpnprd01.prod.outlook.com
 ([fe80::aa9e:3896:8dc9:d9bf%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 17:45:02 +0000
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
Thread-Index: AQHdlfzu0Kgbk4hjiEyFgAN2gBbqfbd0QquAgAAJc1o=
Date: Tue, 29 Dec 2026 17:45:02 +0000
Message-ID:
 <TYRPR01MB12901F905B94686749D16C14F9221A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
References:
 <TYRPR01MB12901B5719343C7DDF3A78AFD9223A@TYRPR01MB12901.jpnprd01.prod.outlook.com>
 <8de22951-0430-42c2-a019-bb07a6498d5a@lunn.ch>
In-Reply-To: <8de22951-0430-42c2-a019-bb07a6498d5a@lunn.ch>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYRPR01MB12901:EE_|OSOPR01MB302911:EE_
x-ms-office365-filtering-correlation-id: 928cb35f-dde6-4829-821f-08df65d3779a
x-ms-exchange-slblob-mailprops:
 JXe7TI5Vt+wYF1Du72KGLTOOts9Bq9cVc+B+u56fgg6NWcThHz25OlF2xY56KRGL7vYMOM69EAp2aAKvf5AwouyafTM2I5oDe+c7MKGVyNy2QeOUuMvoPsc53lF9egsi4+p+V1islhvjQlqWNLiJjd9h0Brg+QCbcAo5WA40A8HdJB6KLM6nbavfe60wJmmqOWZGcxdF6835cxGoCUo98xZ02yoJOkSPtvWPP4HONhifipkSWMmdaNz1bAm/tSIv26EIKyn9UJh6JjvBoiOchAy64K8YG5BnKq69LOptNAD8MySynmvSrJhUhrcYouymgomue2x0FIQvT52C0hXhIORVUosp2Yaa2zHN2bMEoqG7ULcnmgAS5RWLn3tfWVofMvtRxW/RRyMMd6MGtVCuCzwR95WbM+raeOHFcJnyai99FgBeLSwDN4FKiuYaFDgWC0BxhaGTjds878FfsxOkZDA3NoE+RBIm0n2Lb/lvNQAo7s2NeQVPqGXrJO2ea2lH/ztwpXJNDutoZ1uRsjrhFAlx1MPjyDCVN8ugpA3+7d7iJPA0PpkJrSijPa3e92XZqUQWg2GFMTqPGrtojaEmz7Cap4/UThEWmw0GMnuU8+6xmIx7V1aTYeDrmRc6Hk5hxMPsgmZPHP8aS7AwEi+KWoWuSZ82jh2aRrrvPo0ejKF1aDZd3zEtomTdyA+GlQJ3sOjheIcIYiYmWb4LvYEU2wzFDeBxNpwSakFSNS/ltOI=
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|15080799012|4040399003|15030799006|19110799012|31061999003|8062599012|8060799015|41001999006|24121999003|22091999003|261223233016899003|24021099003|40105399003|3430499035|26121999007|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?Windows-1252?Q?NSGI8KKz9CHX4ZSxiitD0Xk4JeqjtK713XTVCBL2FjTGJ+A4PD7NeRxa?=
 =?Windows-1252?Q?2qoWaUbQKkXsfdhVkXFPMbYw8dJrgh6oDMix9dKArkFhz3C6Rw599ERl?=
 =?Windows-1252?Q?qaLv0aY5xMg7Lz+jcucRh2NN/xDhk/BGFquRj/JbPmjdP9P96D0qo1w6?=
 =?Windows-1252?Q?WKRRqDuC/BvZGTxc0rXBPrO1zk4deynOEKul/eQT06UzO+xIbdTynIhQ?=
 =?Windows-1252?Q?OE0fk0GM1rG5Jf/9SXY/fb678DYb0C+27pHDXuTuBJ8Yr+WM7HznufEB?=
 =?Windows-1252?Q?SGEaTkdyx76Lw+bVf+RF55JO1JkfN6jxTiB86GSyVJ01yYB++5NA9IdD?=
 =?Windows-1252?Q?vVjjKxuVFAmdoCFEMdLxE5Y9FEgJW9grd6ORqab5K5OtwlMOxPElAJIG?=
 =?Windows-1252?Q?y8NX3AtcElehISlykAJTYx0rQmfVni8ICGHrcs8xLs3OqzHYWNNzqbF7?=
 =?Windows-1252?Q?psWnCxIDj0EiZoCf8oIJaiKDmKtXTdXp5pXvWrhz5tQFY7kfCXNfIm9C?=
 =?Windows-1252?Q?G5x/pcmCxJxNqS9JxNwNLMQOlr0b1DK7zVaeOQQdbB7DzPq/tw0R43SE?=
 =?Windows-1252?Q?npAAIq0ytp7DozcaqF8SgR/i+fFIIbT5v/Bt6D6mP1TMiHMSaYD60c41?=
 =?Windows-1252?Q?dx6CB3OKrVeVdaPfnBEXveaTDodQLEt7sB7BQZ915ywh1syR2pxTZdyc?=
 =?Windows-1252?Q?WaaEiz/venel1dl67G2him5XPm4xgJjExr8BXIxKlGIrLzT4LR175S5t?=
 =?Windows-1252?Q?STBoHxURe2n0KCJ/tuu2sM4y9jJm9rvj4VaGjJz16gr/JJYe/KFOiTYG?=
 =?Windows-1252?Q?qcS3fOcQfVtHtrh1o8MKoHZhy1BmWIwglu+SwqI84ACaXYAzZe05WO7z?=
 =?Windows-1252?Q?iQN7n+oGasgRnGKUBFv3lqs4H0rVjcPCC5LjJQ06girWgugj02b55up1?=
 =?Windows-1252?Q?c+HlTYu9/vZe4Mi5ldaPeQtmafscq5cTfnDIPx+rxx3ICWFH78Md1WBg?=
 =?Windows-1252?Q?oio5I69IwgUbRKyf/sGnT7rs49vNVx87VdNzLIhIPIhZXWPlVoxSnvXW?=
 =?Windows-1252?Q?vxLW9k7CJ1+rfPoKkk/qpNpLb3PClwbpt2fDkrVXHp2eZA9fjDIFWGPX?=
 =?Windows-1252?Q?VtIzKNq1nV65JXNH87iC55VP2MWbuAL4pWDKMzamchrxsV2fczC77tcW?=
 =?Windows-1252?Q?Go0dWpNjZhQ=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?gNx/tCvA1EjimcpbFHt5Evn02+40dQ49pUIGBSDt9S6+d8tGg6gcT7zo?=
 =?Windows-1252?Q?ZcNY5Iz3PGML+Dne8hT2FERxB7cphRo6r1A3gETj4Q/vLeOE6RjPGiOw?=
 =?Windows-1252?Q?5WUKV95YD/zrpFiV3D3R9+LWtKIr53OsppTU68TFLtTDmMWwY6tKS8hQ?=
 =?Windows-1252?Q?fXR2wp//GtztEFJ5yhXm6/MKqoKZDOZtY9gO3FU+hc8+/alF+9Ho/yk2?=
 =?Windows-1252?Q?xftxxanRN9617epAqj0f7hvGz3KjOwPE6itaB1Wm03SzetFKi/dyixSO?=
 =?Windows-1252?Q?l4P1Ilw0nr+C8mf6cTeR9T1FS66aT+ucfeMEp+CD3m6r0lc2haPIdhx2?=
 =?Windows-1252?Q?KCyvsxYyTQisPr2tJpVZZM1rzIUoCCMUu2zcu0l3+R1A4tO2vtObvPC4?=
 =?Windows-1252?Q?P0MMjBskWvxHVJou+Z8lAP/T2DOOiflXHxZ04M2uFel8hERtwEkcZx3C?=
 =?Windows-1252?Q?NrL/iHJNk5lx8eI3U0jcvcuxopyIQx8/ZEqt7wzH+Vp6s+aMGFYulbVy?=
 =?Windows-1252?Q?hHKHOUaT7hc9tDMLItJyyzuYrGrJs1tr2Ur3Za9pW7OeR/by5m5ZQgK4?=
 =?Windows-1252?Q?ODUJVJQCEQTgM3wfHTkNPQZJwopAu3oNkpvVNx/oZ7Ahth4qAyqYQ7Gp?=
 =?Windows-1252?Q?829VKmPtAnxZfRF5OZX7/aEBIyldzauhzRv705rGgdB9IMGVUN9Tqa4K?=
 =?Windows-1252?Q?88YfuEgd9X457rkzWDhdFjmlmIjnFwdDWPz61uu38gDs5X5wpFhwAlnf?=
 =?Windows-1252?Q?fj6T3eGuTHN7EOWS6JWGitoK+iclHw6y1GKgCJN47ZIXX+7caAkbO1md?=
 =?Windows-1252?Q?CiSgvyEHVucwPthSd2oe1pFuOLfmeaCD4mbWVdEAmLnYUI9B7rzepEhJ?=
 =?Windows-1252?Q?KU7LUZuaq8dYWBKFWp6+YAGgnyw7lCDBmy4INxB4CMFNugQYUIygcrUS?=
 =?Windows-1252?Q?tOFRa8zzAm2uEEhfMp4b/sGwETovNCMm7Rw+Xkn1JwxGgW4VrLt9d3tS?=
 =?Windows-1252?Q?X6WJIH4Bj3KrtN9h0dVgVQ7K37MNl38gULnoR9B/W5hpRM0UotyfIkVH?=
 =?Windows-1252?Q?2Y9NMbfksefACoa/lqFe4VYFaMWHsTrC2qn7GbRkS8WmTpNIFchXZRvE?=
 =?Windows-1252?Q?nLcLwZ8httHVz5zztS6vMU5LFIPCEfVSs1Y+30RKshnm/YA/7H8xOSE4?=
 =?Windows-1252?Q?IfSsBgJDgWZfQoKmlNUnkbiUwhZP9fWuQ4d0AVTGtlVkC1hzkdIgQEcj?=
 =?Windows-1252?Q?lqFsRe2WNjz39EksP13YlpSb9gi4ThWRRigrBKZ7JUrcrkdbI+R6F0gy?=
 =?Windows-1252?Q?D/SfhYpGXlaeJ3sCJMUh8iLBSZj2Z+t+jXaNIoXTgK8awtHO5cMPyOTN?=
 =?Windows-1252?Q?p2wtRk9xwQeSo+ZJi1q4aPEvQM2NbZqBEa3+Sx07Ss3QnCVF2ACtWdHt?=
 =?Windows-1252?Q?7z3cQPv6tJ0y1HS9fuxEuTsyNws57MDEpIe589mGSGg=3D?=
Content-Type: text/plain; charset="Windows-1252"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 928cb35f-dde6-4829-821f-08df65d3779a
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 17:45:02.8555
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB302911

Hi Andrew,=0A=
=0A=
> I don't know RSTP too well. If there has been a topology change,=0A=
> shouldn't there be a call to port_fast_age() anyway? Or does it=0A=
> operate differently to STP?=0A=
=0A=
The key point is that a topology change can occur elsewhere in the=0A=
network while the local bridge ports remain in Forwarding state.=0A=
=0A=
In the current DSA implementation, dsa_port_set_state() triggers fast=0A=
ageing when a port transitions from Learning or Forwarding to Disabled,=0A=
Blocking or Listening.=0A=
=0A=
However, receiving an RSTP BPDU with the Topology Change flag set does=0A=
not necessarily involve such a state transition.=0A=
=0A=
For example, I used the following configuration in my hardware tests.=0A=
=0A=
- Port 3 =97 old path to the destination=0A=
- Port 9 =97 new path to the destination=0A=
- Port 13 =97 traffic source=0A=
=0A=
All three ports belong to the same hardware-offloaded bridge.=0A=
=0A=
1. The switch learns the destination MAC address on port 3.=0A=
2. Unicast traffic addressed to that MAC continuously enters port 13.=0A=
3. Port 9 receives an RSTP BPDU with the Topology Change flag set,=0A=
   simulating a topology change on a neighbouring bridge.=0A=
4. The userspace RSTP daemon requests an FDB flush on port 3 via=0A=
   brport/flush.=0A=
5. Both ports 3 and 9 remain in Forwarding state.=0A=
=0A=
The flush request succeeds, but no state transition occurs to trigger=0A=
port_fast_age(). The stale entry therefore remains in the hardware FDB.=0A=
=0A=
I confirmed this behaviour on both NETGEAR switches described in the=0A=
cover letter.=0A=
=0A=
Hardware FDB entry removed=0A=
=0A=
                 Before    After=0A=
GS316EP (RTL8382)   0/6      6/6=0A=
GS750E  (RTL8393)   0/6      6/6=0A=
=0A=
Without the patches, no traffic reached the new port during the entire=0A=
eight-second observation period while the destination remained silent.=0A=
=0A=
With the patches, traffic reached the new port through unknown unicast=0A=
flooding, with a median time to first reception of approximately 10 ms=0A=
on both switches.=0A=
=0A=
The underlying issue is that an explicit bridge port FDB flush request=0A=
is not propagated to DSA. This can affect any userspace application=0A=
relying on this interface, independently of the spanning tree protocol=0A=
in use.=0A=
=0A=
Thanks for looking into this!=0A=
=0A=
Hiroya=
