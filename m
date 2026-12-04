Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388377;
	b=xJPKbxSqcjSvJ1uI3iGlie+QSgQK0vL8+lG0y9Ri5L5QNp/d+LJA9JTsPpgX/r0wC38T
	 ajoyL+10IzrsA0hae49Hq//ua5kkb9zCwUYvx5XfdrGuwJ8+IqCMNg0NFE2qJeN0apWf9
	 OJIfyvMW4smwXvdFhjoQ4s7n0Mz/UPL6lJr1nQGdW/I30qTorgtX5As90RZDr0ptnHCdA
	 40AMBVx2eT1EBPy4uwJzF4zxf6SLZncH+UXrSjiBZcMC4+9wKfCVmr1Vi7xy5APZNXZXX
	 sqqwTJg7iwnapohPtlZ2AavyW2LeDchXk16IgP06GOf4ZeL9exIHU5j13wHO/zb/TGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388377;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uffxVrJK2kNIgpC7P1WG3fgZsATNZkg5UaDpr1ZfjlQ=;
	b=GJreZ+a8jbPharU8+ePMFHzAijSdJLGau6EB6ur4vGCLw0o9+H9v4dipiJ+p0e/2xhi7
	 VG7bn6PQmZHxjOc71OT/uTRjrl4/JuvbZ1mSiS4RmuIsbedXvX0fCzwA/L8NX2uailbVu
	 6+XDK1UGrOLOF3SxsNjwxlhm5vP1P/Eq5kbCd1wiCp2KcatpDNxZKn3qKEtM/qV1cedCE
	 vWu2QpWZCErYY4kZL/mHbgALMd1d/H8VGfnF4l4uCrVszj0el9Q/COtl4oqijqB4mE1cd
	 +UXRRB8dF06IZ1aqBMU2ROhBlaRlnPT9zyUxVsGXgGRA6RUBoYM8Nm5aCh+qtahqjqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RUmSznmZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.58
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013058.outbound.protection.outlook.com [40.93.196.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E85E606A32D
	for <bridge@lists.linux.dev>; Fri,  4 Dec 2026 12:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E85E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RUmSznmZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yuzAQgbLohiNQBEA83rMRxKTlPKwX671XI12Qh0iEDYtMU6IcECXpeEHw0onmZkmfvphvgQum7z0aJGSTs7b9kT35FOf9+EA9v7wnQku54qFCJ7ZSFkuaV7jPkzZRJPhnUfRuDDNXLSxXHK9b9NzDQaB4U5Mgmad2kWMnJVtSaB5/c/WTzDWLh4Q/+zBP1ODGwIEpWsYJAOTUmfyk/7aGV0bCANtQjoAcFGqFzVVdWe+SsefUnx4rVvP8YSVCI41dSXBxk4AjyzQJVdKIHzco4YMBwh+wj4TY2ZSwLIK1eXjj9DL7LuKLKsbqLs36nDq/ws+QcjZyJyyVaj09osPJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uffxVrJK2kNIgpC7P1WG3fgZsATNZkg5UaDpr1ZfjlQ=;
 b=HCFFqDxBxDFClQqBoNVeuz+eBhETlF+aV7LrMvbHzy+Koe2HgjPgyPt876BzILwCLKUQ7pASqsBJ7yZV6Q568C8VY3y6AYh3E1iSOmNCAKn3u5bjEaJhjKefjisAxOaPt8zc+8ecAyNTm29tRc7U+NK8ky9VwAr56140t9rinoItj5CewI+YAzO2M9eqZyFMxQHbDPLv9ID8QRz/iPkHeHqRf08u5N13WpTpaG2AbJwIqVZwImnZNyWGh/Q5ny3IVQN/uINcvUfrqwH5+n/WgGWRcLdhWiVqTCk1+9SLkrpa+jZX2cgn3SrL3WV89s6fQTUnBj8gaUTkgx1PxYvRhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uffxVrJK2kNIgpC7P1WG3fgZsATNZkg5UaDpr1ZfjlQ=;
 b=RUmSznmZ+wsmt1IIm6qvD7PMrQItjiC53DHA4f8PKLKf0/eaaPzhqI0ArwDI+RU06v+BeQ4nHX8ZU2f5ASxOinl8KU0OARnF7HXrPmqV7hkLPdyLvqtT6MF6wqkWnIpA0SUNr32r+EtbLRX/tOb2MzVCRJkgbBScP/kkgzAOAMiuc+VBU9U8PTgZe/5Wsr2AdFOLmtho6Jzgg/BrpDG/fmfB+6gXbDXtUSLmRbuG4K6MtnlU7odsy04rQRXlHySfj9VVQmvtMs2jJxa6a7e39DQthu3Uve5i0s9sy+fPWS086uL1UNc09MODciqPeKQcbx8FXZa5GSIwzWfZ4YgNMg==
Received: from BN9PR03CA0979.namprd03.prod.outlook.com (2603:10b6:408:109::24)
 by LV8PR12MB9418.namprd12.prod.outlook.com (2603:10b6:408:202::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 12:46:10 +0000
Received: from BN3PEPF00022BCE.namprd03.prod.outlook.com
 (2603:10b6:408:109:cafe::24) by BN9PR03CA0979.outlook.office365.com
 (2603:10b6:408:109::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Fri, 4
 Dec 2026 12:46:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BCE.mail.protection.outlook.com (10.167.248.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:46:09 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:55 -0800
Received: from tuxedo (10.126.230.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:45:50 -0800
From: Petr Machata <petrm@nvidia.com>
To: Petr Machata <petrm@nvidia.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "Nikolay
 Aleksandrov" <razor@blackwall.org>, <bridge@lists.linux.dev>, Ido Schimmel
	<idosch@nvidia.com>, Andy Roulin <aroulin@nvidia.com>, <mlxsw@nvidia.com>
Subject: Re: [PATCH net-next v2 00/13] net: Report requester's port ID in
 FDB notifications
In-Reply-To: <cover.1796041491.git.petrm@nvidia.com> (Petr Machata's message
	of "Mon, 30 Nov 2026 14:03:16 +0100")
References: <cover.1796041491.git.petrm@nvidia.com>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Fri, 4 Dec 2026 13:45:42 +0100
Message-ID: <87tsktrz7t.fsf@pmachata.org>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCE:EE_|LV8PR12MB9418:EE_
X-MS-Office365-Filtering-Correlation-Id: 1801c97d-1c70-44a5-561a-08df52049274
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|56012099006|261022105027099003|261028144727099003|261026140227099003|10067099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9gTFS40XmkELJwEkAhPnNSRumfFGT2qL9n6F+BmgUuou3vhdFvgIKIukFcHV80PxB9xo0bM+1h9XXzsMdgom2wMg0NRogJ3n+VIZhdZNDxffFNE6TJ7LekGCuRWX/yljSeBhxTzjOuy2Yq3i77iA7ruRgdMsFJlT/3Ub9hPvaHW/lbR+HDkTdZa1ApLrw5IKk/Uc5gsrwx4kD/D9JThm8uhhHS2n/Ye8tZAeQ2a+uR91SLjvCMp19SCdCyzyqEIy01nzhSNJ5E7ap560jyUs2e3jyXfUO9eqBUYbsDFd2CxhN8lHJB0vhStanGb3EXln9/jyrpPOHnxktYO8A8A29UWIGbb/2WoaTZAWAUofuGQA0mUoo45K5HlW0uYrWwAiQ4+z2ioGe4+0UPzGgJsDAFqrdtmmF70QSSxbYcfwM35Xw1h8LqnwhP1Poq5BsYX//5ts18cj/CiKhKf85c9wCvvy/A0xe0NcJ5fBjmrwb35LN59GbTTrHy2dppYI1qAg/qm5ulumzhbCGyWO2Q3TRAs5mqSos5iFFcRJYUNIptLdOUAaqMw7je7NId/2PbBdmuJ781KoeP//9FPqV4PXTg01dQ4ikuJHOLGb+UAqI9tl0/iOD/yH+jbCRsYgenaj8y9Mj9YlGl58ar6olg/6qEjrPqwFyP39i+Tq/mK/NnsU/vBop1bdamx15qR1fs7G8ZY+1Ovi9LAnBxu+D8VhJg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EAaBeiqaea1DN1GmHIrEuHnh/mM2OwKA4L5DDWAU9uEWeXongK2KqdvIqmS/zXqlUMAcn5ZJBG6Hea9d24K/NPE9wREReT4rK/yLW/ovvPoZt7ybCBFzHTwG02Zh201gqNAdcpwWOm7RTsISlzZTYh1kMfO6WTUg6i07hE84qHAiFBDk+Rlc1hUnQsMM7nIfx7kXyxYRnnjuHe1eh/Y7dANHEpP7j+dLNsSI9mSqKXwfavPz3ZwkQzOV3ivbJ+fEHI1vKyCZaYbaqdU6DdMjKDesAzXHa6L2rIX+Gv6WoOcnKqOXOdzYDyd/x4sPyk9YCm4RTRJB/AUkmPiOUN3q66Jsj9D3iu4x7EWPk2raMlaouEYo/aS64dlPUextRw18YZX6R9hF1hV7dFrd2NnwlvKNBIvU5Pi4+gnV9E3mFZqDfEO+Oh2rv/DA5vUDtc7z
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:46:09.8636
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1801c97d-1c70-44a5-561a-08df52049274
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9418

I see a conflict report in PW again, so I'll respin and fold in the
Sashiko citations as well.

pw-bot: cr
