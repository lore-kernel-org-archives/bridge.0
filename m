Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149006;
	b=TRU8h7Y0EnUX5qcojMBbpIhnoImkvrhQRyEzmUqU+NM3MRJs1frgqGcQtw3ADZvO2siD
	 MdOpz68Vx7mQgCojZA+We1xuyqLxa5LUP7SyLC/CiA3Nhd5EdXWpcMscP+E/UQ5n3iIK7
	 YZsfkn3vgwmCd4o7t6MzFulHWj1WW63LRN36u5jk44eDgXpdvGLoE5tRlGK1N+9wACHyy
	 7z3jh73j6silQNOXCCvApnZ3QK5UWpJF/DgQR+5hD+Z2WChfbUa79EHtJGFVRWKFZWbid
	 Po2fMtf2chZ97Nv4QDOFg623VjfTv40gkKaoWmXTbUqy8L6GHTnGAexha8eJ/oVCV7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149006;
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
	bh=K26/KIow+8sCMpQ2OXZ3K5QtHxFSZwnjheQPCVGnfAk=;
	b=pGVIH9eDKD5k+cSVfQuBCiUHjXlr2UiumKjmXOi5TBzd0LnvS2DrJfBaUUWtS09EdJ1O
	 o1NZfwO1xHDK9A6gnutjeBHrk8mPezXJLKIOWEhlOk27x7t50li5Lr6WEm+R4YFkvxhiA
	 ZcQi7skFcu5lpKQbCcoOw5/uBB0FeN8Go1KmGS35I/JGR3+jcn6/jBN3CafeOJe5Iu1MJ
	 K5r4cw/c0FLgxUXY1G8HRh2+oaSf8ahDc5qVNe8/SJn9hnnO2c+Ua7uank44cD0y3fX0i
	 m86XB5ODkeGvrHfsmy8i071uc7HzSI3QkKdxfXijAWq5xQ+YVKjNixH9xDrIgsEQT3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WVhs2YDv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.66
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010066.outbound.protection.outlook.com [52.101.193.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A278606A335
	for <bridge@lists.linux.dev>; Tue,  1 Dec 2026 18:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A278606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WVhs2YDv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=arxtVV6O7fB00uK2hPRhY2DjdwMD/rlVPGlq+TDledVthIDfz1vgGhwDykXKZuyY490K2s+kFkU9NKu+IAsvoccbIj0Qb60MHPFSi1cbWzIXcPwzY087E9SJzAozp9kRvv0EfkBy/t4DXL30E48tko8KefW2xaUaXuSDluOkrG2w/AcZXNYvCAa7HccvgJZzsIBYhZK7dpBFGifRHoh7RH1DNApOuOPSK1cNMX+/ti5vg3XiuMNp6WQbK23mjXCNwjxRGGnwsp003mdlsfzb2AWcW6ikXT8rExj75JRx9d3j/+z6nn3tWIym2H+J4MuJ8TnlvPwpQ0pZKW0W/7dP+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K26/KIow+8sCMpQ2OXZ3K5QtHxFSZwnjheQPCVGnfAk=;
 b=NMbXlgNs0q8E39/iv58tvqvINEVvH2daZsv01RRYgxWu+XcnsMDzAgS0mC6F4jlyXPsFXcfs+0MDyVF8A3zwnryhkNXQf4lYnd3wkAi6RFky2wqUz7qvgXk95rUnFhQdKkomSNX6ro1uEwhDuQt2a1HTJWoUxykVbXfbhTj7rQN0A4rO0gI4lNg7nr32xIVwFj2GHFHPVKVq3aKhkeI9vgPRP1C/gMrxsHnhxwqlfEQ/b9jnMxN93Bxc0Aqs2cO9ynu7jTDtkt+nmiyOmkW1EYMSlizVU+RhWIz4XKQDRmwIY54GsGFeI7DNBAvcdPMub7TmA7xqBjbQWtfdMw11eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K26/KIow+8sCMpQ2OXZ3K5QtHxFSZwnjheQPCVGnfAk=;
 b=WVhs2YDv/+aX7HIcftlXk+NA16/fThr1c735F16DyRuoIyrY0AaP1CLlMKFcR30bujpjLExKUzbXCD+KYucqeCrcsvcexWZm53vXIVANkqQsdJTJmfvMZebbUIIPoN5ZGni4LP58Zh403tpXKu93Td2+7AYQyklD16+qnyQSzk20EQTK9PfJj9sg7+cm1dm/K4ArdOd43EIaXvMVbUXsSGed2J5uKBMUKCHi37wVj1/6WneVrL+unyixW1F/K9NV2QLONHJnc16PAVD1guggAt+YNYK5l50i0cUf2ezIvs7ySz2Lbhna/71fA7yawbju1I4B9xgFN1Cp5lxOQsOQpA==
Received: from PH8PR07CA0039.namprd07.prod.outlook.com (2603:10b6:510:2cf::7)
 by SJ2PR12MB9139.namprd12.prod.outlook.com (2603:10b6:a03:564::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:16:29 +0000
Received: from PH7PEPF00000012.namprd21.prod.outlook.com
 (2603:10b6:510:2cf:cafe::12) by PH8PR07CA0039.outlook.office365.com
 (2603:10b6:510:2cf::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 18:16:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH7PEPF00000012.mail.protection.outlook.com (10.167.243.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Tue, 1 Dec 2026 18:16:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:15:59 -0800
Received: from tuxedo (10.126.231.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:15:53 -0800
From: Petr Machata <petrm@nvidia.com>
To: Petr Machata <petrm@nvidia.com>
CC: <netdev-bot+sashiko@kernel.org>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<horms@kernel.org>, <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>,
	<razor@blackwall.org>, <bridge@lists.linux.dev>, <idosch@nvidia.com>,
	<aroulin@nvidia.com>, <mlxsw@nvidia.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH net-next v2 01/13] net: Introduce struct ndo_fdb_parms
In-Reply-To: <87ecc0uayt.fsf@pmachata.org> (Petr Machata's message of "Tue, 01
	Dec 2026 19:12:10 +0100")
References: <36a8818d315eaf6de10f97d9f3c691d821664d85.1796041491.git.petrm@nvidia.com>
	<179613062858.3146.7650139922533019233@kernel.org>
	<87ecc0uayt.fsf@pmachata.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Tue, 1 Dec 2026 19:15:50 +0100
Message-ID: <875wxcuasp.fsf@pmachata.org>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF00000012:EE_|SJ2PR12MB9139:EE_
X-MS-Office365-Filtering-Correlation-Id: ea678603-0556-4318-37cc-08df4fd7386c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|10067099003|11063799006|56012099006|261021123027099003|261026121527099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	Cltj0brGp0wdMOKCdRggOn/oda6AqxMlZUpJsYzzoVjgfYtrM1NfTC5xobAP25B7Zp0PyVh5J8ktF8sWinb6y0AzidiVzXZ2esiPsn9i1Lz+QKLiXTGnpO9sI4+hUXaxuDVfvWFAsld46AjkTU9AYNTfVEu6lqTAyVk2lzTwzcJVZOzehw35NRf8bwj126AcxjNTJNV5vxuD8gvKWj3V5pYOpAitN0hYdqsdzRL0IPQn7DMHQL5KwkdKcqNVJ21RNq/s2WUtS6hOQP7FkKeMrlk8jbP6K+Gs5pbjKfAdemRazqNIoSwFVPE1Yrxr/A5X2IzBir0rrCJf/0Tk4jjXtBdoEKSV2rF4nUgnivxUJPiHUr3aeYuuixn+MAS+B35FTx8OqRhj16EJGQ+wa44+JWgU8eNOqTN/gWNuN0XS6cnePw285dma17iLDLzZC2/cwToqx7rJnH/2mEdeS9MV0usO3nSDFBIzKcjVOdsTC7QH+DjogF0ArWiCfHsxF8ee2kbDCR+ibG2OdMNeNfkwY94mdX7ERI+NrjUlu2TkASz7jgZzbkVuMo5Tjb41mFY3vislnbkraJnU+dVOwH5G7G0VWRnJoSyUCh0I0shXnhxvXGo9sAbmHntpI75nguhCD1A/6e3AzxP/ew6pLyNknRt/1AqTXn+gQM3tgLK3kSpv6CaVkpevW4XS/137U456
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(10067099003)(11063799006)(56012099006)(261021123027099003)(261026121527099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S2mt0rzGjAl+GbFRrlef8EwlX1OltF1E0TdeCi4bMi7CzGb6bXezHo2bZVnr6BvwpBUo+LC6G2Poh39lGdxJ4FluQLdudDeCpDdm6CSg6ktd6QcyeTlAmL+q7zyUdDKIJcEXd3QARH9rDrdAuvQaePd+MJDju+b4cJJu8F6dZmhBASNjUdkVB+f/47mTjfPZNNPd8UCuhccajyK3yDBQd4n8XWm8GFb8VV54PMJYoLQNB6qNKcY55UaDkFBs2wEoFft9DhKkEdYVm8hm1xAkMASfrYdhTLnnM+mW9aT87PQB32Nz0SigQuhXPcCcLJ5gO1DBBu7ugLUCrTAw6JLQWHGxJQAnX6LtbIg1onc/dIOai2++agfm5rx2iccoPrqkvswfXMyclGrVyu0zqaKsBLpdcyk/JMJowW2XSv7NULjKGPITgI0HLufJo58I6WtE
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:16:29.2174
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea678603-0556-4318-37cc-08df4fd7386c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000012.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9139

Petr Machata <petrm@nvidia.com> writes:

> netdev-bot+sashiko@kernel.org writes:
>
>> Could either .flags = nlh->nlmsg_flags be set in rtnl_fdb_del() and
>> rtnl_fdb_get(), or @flags be documented as valid only for ndo_fdb_add?
>
> It could, but it seemed like overkill, which is why I didn't do it.

I mean, the latter could, the former makes no sense if the flags are
unused.
